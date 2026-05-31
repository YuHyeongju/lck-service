whenever sqlerror exit failure rollback;
set define off;
alter session set "_ORACLE_SCRIPT"=true;

begin
    execute immediate 'drop user c##shbank cascade';
exception
    when others then
        if sqlcode != -1918 then
            raise;
        end if;
end;
/

create user c##shbank identified by "1234";
grant connect, resource, dba to c##shbank;
alter user c##shbank quota unlimited on users;

exit;
