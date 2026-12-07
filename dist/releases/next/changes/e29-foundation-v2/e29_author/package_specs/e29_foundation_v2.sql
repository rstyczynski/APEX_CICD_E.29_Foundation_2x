-- liquibase formatted sql
-- changeset E29_AUTHOR:1796686693885 stripComments:false  logicalFilePath:e29-foundation-v2/e29_author/package_specs/e29_foundation_v2.sql
-- sqlcl_snapshot src/database/e29_author/package_specs/e29_foundation_v2.sql:null:ab248ebf2fcf5525af8ada7b76d46c1a8059be82:create

create or replace package e29_foundation_v2 authid definer as
    procedure write_greeting (
        p_component  varchar2,
        p_request    varchar2,
        p_template   varchar2,
        p_parameters sys.odcivarchar2list
    );

end;
/

