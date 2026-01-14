# IGC Cert Development Server Configuration

AWS EC2 개발 서버 설정 및 유지보수 문서

## 서버 정보

- **IP**: 43.201.33.141
- **Region**: ap-northeast-2 (Seoul)
- **OS**: Amazon Linux 2023
- **구성**: Docker Compose + Nginx Reverse Proxy

## 사이트 목록

| 사이트 | 개발 URL | 운영 URL | PHP Port | 테마 |
|--------|----------|----------|----------|------|
| IGCert | http://43.201.33.141/igcert/ | https://igcert.org | 9001 | rt_igcert |
| GICert | http://43.201.33.141/gicert/ | https://gicert.org | 9002 | gicertorg |
| GPCert | http://43.201.33.141/gpcert/ | https://gpcert.org | 9003 | gpcert |
| DNA-Tec | http://43.201.33.141/dnatec/ | https://dna-tec.org | 9005 | dna |
| RUS-Test | http://43.201.33.141/rustest/ | https://rus-test.org | 9004 | rustest |

## 디렉토리 구조

```
/home/ec2-user/
├── docker-compose.yml          # Docker 컨테이너 설정
├── docker/
│   ├── Dockerfile.php          # PHP-FPM 이미지 (ionCube 포함)
│   └── php.ini                 # PHP 설정
├── www/
│   ├── igcert/                 # IGCert 웹 파일
│   ├── gicert/                 # GICert 웹 파일
│   ├── gpcert/                 # GPCert 웹 파일
│   ├── dnatec/                 # DNA-Tec 웹 파일
│   └── rustest/                # RUS-Test 웹 파일
├── backups/                    # 데이터베이스 백업
└── .env                        # 환경 변수
```

## Docker 컨테이너

| 컨테이너 | 이미지 | 포트 |
|---------|--------|------|
| igcert-mysql | mariadb:10.6 | 3306 |
| igcert-php-igcert | custom php-fpm | 9001 |
| igcert-php-gicert | custom php-fpm | 9002 |
| igcert-php-gpcert | custom php-fpm | 9003 |
| igcert-php-rustest | custom php-fpm | 9004 |
| igcert-php-dnatec | custom php-fpm | 9005 |
| igcert-phpmyadmin | phpmyadmin | 8080 |

## 데이터베이스

- **Host**: 172.20.0.2 (Docker 네트워크 내부)
- **User**: igcert_user
- **Password**: igcert2026
- **Databases**: igcert, gicert, gpcert, dnatec, rustest

## 관리자 계정

각 사이트의 관리자 계정은 운영 서버와 동일합니다:
- 아이디: admin, saminil 등
- 비밀번호: 운영 서버와 동일 (백업에서 복원됨)

## 주요 명령어

### Docker 관리
```bash
# 컨테이너 상태 확인
docker ps

# 컨테이너 재시작
docker-compose restart

# 전체 재시작
docker-compose down && docker-compose up -d

# 로그 확인
docker logs igcert-mysql
docker logs igcert-php-igcert
```

### Nginx 관리
```bash
# 설정 테스트
sudo nginx -t

# Nginx 재시작
sudo systemctl reload nginx

# 설정 파일 위치
/etc/nginx/conf.d/igc-default.conf
```

### 데이터베이스 관리
```bash
# MySQL 접속
docker exec -it igcert-mysql mysql -uroot -pigcert2026

# 데이터베이스 백업
docker exec igcert-mysql mysqldump -uroot -pigcert2026 igcert > backup.sql

# 데이터베이스 복원
docker exec -i igcert-mysql mysql -uroot -pigcert2026 igcert < backup.sql
```

## 설정 파일

### 1. Gnuboard config.php (각 사이트)
```php
// 프로토콜 자동 감지
$_g5_scheme = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] == 'on') ? 'https' : 'http';
define('G5_DOMAIN', $_g5_scheme . '://43.201.33.141/igcert');
define('G5_HTTPS_DOMAIN', 'https://43.201.33.141/igcert');
```

### 2. dbconfig.php (각 사이트 data/ 폴더)
- 테이블 설정이 포함되어야 함 ($g5['config_table'] 등)
- MySQL Host: 172.20.0.2

## 문제 해결

### 테마가 적용되지 않는 경우
- dbconfig.php에 테이블 설정이 누락되었는지 확인
- $g5['config_table'] = G5_TABLE_PREFIX.'config'; 등이 필요

### 이미지/CSS가 로드되지 않는 경우
- G5_DOMAIN 설정 확인
- Nginx의 alias 및 rewrite 규칙 확인

### 메뉴 링크가 404인 경우
- g5_menu 테이블의 me_link 경로 확인
- /theme/... → /사이트명/theme/... 으로 수정 필요

## 업데이트 이력

- 2026-01-14: 초기 Docker Compose 환경 구축
- 2026-01-14: 5개 사이트 데이터베이스 복원
- 2026-01-14: 테마 적용 및 경로 문제 해결
- 2026-01-14: 메뉴 링크 경로 수정
