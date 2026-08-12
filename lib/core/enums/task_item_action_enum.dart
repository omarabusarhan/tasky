enum taskItemActionsEnum{
  Mark_as_Done(name:"Complete / Undo"),
  edit(name:"Edit"),
  delete(name:"Delete");


  final String name;
  const taskItemActionsEnum({required this.name});

}