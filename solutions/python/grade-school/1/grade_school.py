class School:
    def __init__(self):
        self.__students = []
        self.__added = []

    def add_student(self, name, grade):
        if name not in self.roster():
            self.__students.append((grade, name))
            self.__students.sort()
            self.__added.append(True)
        else:
            self.__added.append(False)

    def roster(self):
        return [name for (grade, name) in self.__students]

    def grade(self, grade_number):
        return [name for (grade, name) in self.__students if grade == grade_number]

    def added(self):
        return self.__added
