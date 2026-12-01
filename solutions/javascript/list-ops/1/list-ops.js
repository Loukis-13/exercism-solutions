export class List {
  constructor(values) {
    this.values = values || [];
  }

  append(list) {
    this.values.push(...list.values);
    return this;
  }

  concat(list) {
    for (let i of list.values) {
      this.append(i);
    }
    return this;
  }

  filter(f) {
    let new_list = [];
    
    for (let i of this.values) {
      if (f(i)) {
        new_list.push(i);
      }
    }

    this.values = new_list;

    return this;
  }

  map(f) {
    this.values = this.values.map(f);
    return this;
  }

  length() {
    return this.values.length;
  }

  foldl(f, acc=0) {
    for (let i of this.values) {
      acc = f(acc, i)
    }
    
    return acc;
  }

  foldr(f, acc=0) {
    for (let i of this.values.reverse()) {
      acc = f(acc, i)
    }
    
    return acc;
  }

  reverse() {
    this.values = this.values.reverse()
    return this;
  }
}
