-- liquibase formatted sql
-- changeset E29_AUTHOR:1796686693952 stripComments:false  logicalFilePath:e29-foundation-v2/e29_author/tables/e29_greeting_details.sql
-- sqlcl_snapshot src/database/e29_author/tables/e29_greeting_details.sql:null:393e2d1d70b87a02181bcff7531e9eecc6d4e849:create

create table e29_greeting_details (
    greeting_id     number,
    template_name   varchar2(30 byte) not null enable,
    parameters_json clob not null enable,
    greeting_text   varchar2(261 byte) not null enable
);

alter table e29_greeting_details add check ( parameters_json is json ) enable;

alter table e29_greeting_details add primary key ( greeting_id )
    using index enable;

