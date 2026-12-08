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


-- sqlcl_snapshot {"hash":"25c14d4f2256788b41b9b2eef292746403e8a148","type":"PACKAGE_SPEC","name":"E29_BRIDGE","schemaName":"E29_AUTHOR","sxml":""}