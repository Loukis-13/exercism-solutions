//
// This is only a SKELETON file for the 'Grade School' exercise. It's been provided as a
// convenience to get you started writing code faster.
//

var defaultDict = new Proxy({}, {
  get: (target, name) => name in target ? target[name] : 0
})

export class GradeSchool {
  #students = []
  #grades = []
  
  roster() {
    return this.#grades.reduce(
      (obj, grade, idx) => {
        if (!(grade in obj)) obj[grade] = [];
        obj[grade].push(this.#students[idx]);
        obj[grade].sort();
        return obj;
      },
      {}
    )
  }

  add(name, grade) {
    if (this.#students.includes(name)) {
      this.#grades[this.#students.indexOf(name)] = grade
    } else {
      this.#students.push(name);
      this.#grades.push(grade);
    }
  }

  grade(grade) {
    return (this.roster()[grade] || []).sort();
  }
}
