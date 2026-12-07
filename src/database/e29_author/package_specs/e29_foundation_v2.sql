create or replace package e29_foundation_v2 authid definer as
    procedure write_greeting (
        p_component  varchar2,
        p_request    varchar2,
        p_template   varchar2,
        p_parameters sys.odcivarchar2list
    );

end;
/


-- sqlcl_snapshot {"hash":"ab248ebf2fcf5525af8ada7b76d46c1a8059be82","type":"PACKAGE_SPEC","name":"E29_FOUNDATION_V2","schemaName":"E29_AUTHOR","sxml":""}