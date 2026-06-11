enum RemovedState {
  activeData(0),
  removedItems(1),
  all(2);

  const RemovedState(this.value);

  final int value;
}