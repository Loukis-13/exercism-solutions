class BufferFullException(BufferError):
    """Exception raised when CircularBuffer is full.

    message: explanation of the error.

    """
    def __init__(self, message):
        self.message = message


class BufferEmptyException(BufferError):
    """Exception raised when CircularBuffer is empty.

    message: explanation of the error.

    """
    def __init__(self, message):
        self.message = message


class CircularBuffer:
    def __init__(self, capacity):
        self.capacity = capacity
        self.buffer = [None] * self.capacity
        self.oldest = 0
        self.index = 0

    def read(self):
        x = self.buffer[self.oldest]
        if not x:
            raise BufferEmptyException("Circular buffer is empty")
        self.buffer[self.oldest] = None
        self.oldest = (self.oldest + 1) % self.capacity
        return x

    def write(self, data):
        if self.buffer[self.index]:
            raise BufferFullException("Circular buffer is full")
        self.buffer[self.index] = data
        self.index = (self.index + 1) % self.capacity

    def overwrite(self, data):
        self.buffer[self.index] = data
        if self.oldest == self.index:
            self.oldest = (self.oldest + 1) % self.capacity
        self.index = (self.index + 1) % self.capacity

    def clear(self):
        self.buffer = [None] * self.capacity
        self.oldest = 0
        self.index = 0
