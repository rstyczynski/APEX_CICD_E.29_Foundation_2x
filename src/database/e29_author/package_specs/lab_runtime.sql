create or replace package lab_runtime authid definer as
    procedure assert_ready;

    function record_greeting (
        p_hello_id number default null,
        p_world_id number default null
    ) return varchar2;

    procedure record_greeting_with_id (
        p_greeting    out varchar2,
        p_greeting_id out number,
        p_hello_id    number default null,
        p_world_id    number default null
    );

end;
/


-- sqlcl_snapshot {"hash":"40149259813456545a93bf07dcc3f04112d3259d","type":"PACKAGE_SPEC","name":"LAB_RUNTIME","schemaName":"E29_AUTHOR","sxml":""}