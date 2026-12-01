local School = {}

function School:new()
  self.students = {}
  return self
end

function School:add(name, grade)
  if not self.students[grade] then
    self.students[grade] = {}
  end
  table.insert(self.students[grade], name)
  table.sort(self.students[grade])
end

function School:roster()
  return self.students
end

function School:grade(grade)
  return self.students[grade] or {}
end

return School
