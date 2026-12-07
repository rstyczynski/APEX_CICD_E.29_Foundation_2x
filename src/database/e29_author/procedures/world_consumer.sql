create or replace procedure world_consumer (
    p_request varchar2
) as
begin
    e29_bridge.template_write('World',
                              p_request,
                              'configured-greeting',
                              sys.odcivarchar2list('World'));
end;
/


-- sqlcl_snapshot {"hash":"db4f0ade00cac1dfa3259fe143a5918989647740","type":"PROCEDURE","name":"WORLD_CONSUMER","schemaName":"E29_AUTHOR","sxml":""}