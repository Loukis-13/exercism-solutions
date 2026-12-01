export class GradeSchool {
  #grades = {}
  
  roster() {
    return structuredClone(this.#grades);
  }

  add(name, grade) {
    if (!( grade in this.#grades))
      this.#grades[grade] = [];

    for (let students of Object.values(this.#grades)) {
      if (students.includes(name)) {
        students.splice(students.indexOf(name), 1);
        break;
      }
    }
    
    this.#grades[grade].push(name);
    this.#grades[grade].sort();
  }

  grade(grade) {
    return [...(this.#grades[grade] || [])];
  }
}
