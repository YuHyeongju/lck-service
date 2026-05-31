set define off;
set sqlblanklines on;

-- ============ 굿즈 (lckGoods) ============
-- '경기 관람권(1인)' 이름은 예매 로직(TicketingDAO.checkTicket)이 정확히 이 문자열로 조회하므로 변경 금지
insert into lckGoods (name, ticketCount, image, productCount, saled, deleted)
values ('경기 관람권(1인)', 100, 'ticket.png', 100, 0, 0);
insert into lckGoods (name, ticketCount, image, productCount, saled, deleted)
values ('T1 응원 유니폼', 500, 'goods_uniform.jpg', 10, 0, 0);
insert into lckGoods (name, ticketCount, image, productCount, saled, deleted)
values ('LCK 포토카드 세트', 200, 'goods_photo.png', 30, 0, 0);
insert into lckGoods (name, ticketCount, image, productCount, saled, deleted)
values ('LCK 응원 키링', 150, 'goods_keyring.png', 25, 0, 0);

-- admin 에게 '경기 관람권(1인)' 5장 지급 -> 예매가 바로 동작하도록
insert into lckMemberGoods (goodsIdx, count, userid)
select idx, 5, 'admin' from lckGoods where name = '경기 관람권(1인)';

-- ============ 경기 (lckGame) ============
-- 예정 (status 2) : 예매/승부예측 대상
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', 'T1', '젠지', null, null, TO_DATE('2026-06-05','YYYY-MM-DD'), '17:00', 2, 'LoL PARK', null);
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', '광동 프릭스', 'DRX', null, null, TO_DATE('2026-06-07','YYYY-MM-DD'), '19:00', 2, 'LoL PARK', null);
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', '한화생명e스포츠', 'kt 롤스터', null, null, TO_DATE('2026-06-12','YYYY-MM-DD'), '17:00', 2, 'LoL PARK', null);

-- 진행중 (status 1)
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', '젠지', 'Dplus KIA', 1, 1, TO_DATE('2026-05-29','YYYY-MM-DD'), '19:00', 1, 'LoL PARK', null);

-- 종료 (status 0) : 일정/기록 표시
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', 'Dplus KIA', '농심 레드포스', 2, 0, TO_DATE('2026-05-22','YYYY-MM-DD'), '17:00', 0, 'LoL PARK', null);
insert into lckGame (title, redTeam, blueTeam, redScore, blueScore, gameDate, gameTime, status, stadium, url)
values ('2026 LCK Spring', '피어엑스', 'OK저축은행 브리온', 1, 2, TO_DATE('2026-05-20','YYYY-MM-DD'), '19:00', 0, 'LoL PARK', null);

commit;
exit;
