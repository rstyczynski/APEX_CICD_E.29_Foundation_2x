-- liquibase formatted sql
-- changeset E29_AUTHOR:1796740222119 stripComments:false  logicalFilePath:bug69-world/e29_author/package_specs/e29_bridge.sql
-- sqlcl_snapshot src/database/e29_author/package_specs/e29_bridge.sql:69a0603071e0464d30c2d4fe1948b922ffc5e1e2:25c14d4f2256788b41b9b2eef292746403e8a148:alter

create or replace package e29_bridge authid definer as
    procedure legacy_write (
        p_component varchar2,
        p_request   varchar2
    );

    procedure legacy_write (
        p_component varchar2,
        p_request   varchar2,
        p_message   varchar2
    );

    procedure template_write (
        p_component  varchar2,
        p_request    varchar2,
        p_template   varchar2,
        p_parameters sys.odcivarchar2list
    );

    function read_message (
        p_request varchar2
    ) return varchar2;

end;
/

