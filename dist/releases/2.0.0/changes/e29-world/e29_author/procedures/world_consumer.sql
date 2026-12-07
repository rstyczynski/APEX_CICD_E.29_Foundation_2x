-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684684010 stripComments:false  logicalFilePath:e29-world/e29_author/procedures/world_consumer.sql
-- sqlcl_snapshot src/database/e29_author/procedures/world_consumer.sql:c350f0372237b86dc40e063452e616d15ff56d0c:db4f0ade00cac1dfa3259fe143a5918989647740:alter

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

