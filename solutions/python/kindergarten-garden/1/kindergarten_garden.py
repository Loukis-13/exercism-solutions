class Garden:
    encoding = {
        "G": "Grass",
        "C": "Clover",
        "R": "Radishes",
        "V": "Violets"
    }
    
    def __init__(self, diagram, students = ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Fred', 'Ginny', 'Harriet', 'Ileana', 'Joseph', 'Kincaid', 'Larry']):
        students.sort()
        self.diagram = diagram.splitlines()
        self.students = students

    def plants(self, student):
        index = self.students.index(student) * 2
        return [
            Garden.encoding[self.diagram[0][index]],
            Garden.encoding[self.diagram[0][index + 1]],
            Garden.encoding[self.diagram[1][index]],
            Garden.encoding[self.diagram[1][index + 1]]
        ]
