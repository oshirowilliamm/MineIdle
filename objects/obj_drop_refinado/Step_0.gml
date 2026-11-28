//so fica visivel na vila
visible = room == rm_vila;

//se n tiver visivel, n roda nada
if (!visible) exit;

event_inherited();