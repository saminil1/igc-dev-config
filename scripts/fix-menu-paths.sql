-- IGC Cert Menu Path Fix SQL
-- 개발 서버에서 메뉴 링크 경로를 수정하는 SQL

-- IGCert 메뉴 경로 수정
UPDATE igcert.g5_menu SET me_link = REPLACE(me_link, '/theme/', '/igcert/theme/') WHERE me_link LIKE '/theme/%';
UPDATE igcert.g5_menu SET me_link = REPLACE(me_link, '/bbs/', '/igcert/bbs/') WHERE me_link LIKE '/bbs/%';

-- GICert 메뉴 경로 수정
UPDATE gicert.g5_menu SET me_link = REPLACE(me_link, '/gicert_kor/', '/gicert/') WHERE me_link LIKE '%/gicert_kor/%';
UPDATE gicert.g5_menu SET me_link = REPLACE(me_link, '/theme/', '/gicert/theme/') WHERE me_link LIKE '/theme/%';
UPDATE gicert.g5_menu SET me_link = REPLACE(me_link, '/bbs/', '/gicert/bbs/') WHERE me_link LIKE '/bbs/%';

-- GPCert 메뉴 경로 수정
UPDATE gpcert.g5_menu SET me_link = REPLACE(me_link, '/theme/', '/gpcert/theme/') WHERE me_link LIKE '/theme/%';
UPDATE gpcert.g5_menu SET me_link = REPLACE(me_link, '/bbs/', '/gpcert/bbs/') WHERE me_link LIKE '/bbs/%';

-- DNA-Tec 메뉴 경로 수정
UPDATE dnatec.g5_menu SET me_link = REPLACE(me_link, '/theme/', '/dnatec/theme/') WHERE me_link LIKE '/theme/%';
UPDATE dnatec.g5_menu SET me_link = REPLACE(me_link, '/bbs/', '/dnatec/bbs/') WHERE me_link LIKE '/bbs/%';

-- RUS-Test 메뉴 경로 수정
UPDATE rustest.g5_menu SET me_link = REPLACE(me_link, '/theme/', '/rustest/theme/') WHERE me_link LIKE '/theme/%';
UPDATE rustest.g5_menu SET me_link = REPLACE(me_link, '/bbs/', '/rustest/bbs/') WHERE me_link LIKE '/bbs/%';

-- 팝업 이미지 경로 수정 (예시: igcert)
UPDATE igcert.g5_new_win SET nw_content = REPLACE(nw_content, '"/data/', '"/igcert/data/') WHERE nw_content LIKE '%"/data/%';
