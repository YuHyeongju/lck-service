set heading off;
set feedback off;
select 'LCKMEMBER=' || count(*) from lckmember;
select 'LCKTEAMINFO=' || count(*) from lckteaminfo;
select 'LCKBOARD=' || count(*) from lckboard;
select 'LCKVIDEO=' || count(*) from lckvideo;
exit;
