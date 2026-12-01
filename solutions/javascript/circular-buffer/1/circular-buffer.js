class CircularBuffer {
  constructor(capacity) {
    this.capacity = capacity;
    this.buffer = Array(capacity);
    this.index = 0;
    this.oldest = 0;
  }

  write(value) {
    if ((this.index - this.capacity) == this.oldest)
      throw new BufferFullError('Remove this statement and implement this function');

    this.forceWrite(value);
  }

  read() {
    if (this.index == this.oldest)
      throw new BufferEmptyError('Remove this statement and implement this function');

    return this.buffer[this.oldest++ % this.capacity];
  }

  forceWrite(value) {
    if ((this.index - this.capacity) == this.oldest)
      this.oldest++;
      
    this.buffer[this.index++ % this.capacity] = value;
  }

  clear() {
    this.index = 0;
    this.oldest = 0;
  }
}

export default CircularBuffer;

export class BufferFullError extends Error {
  constructor(message) {
    super(message)
  }
}

export class BufferEmptyError extends Error {
  constructor(message) {
    super(message)
  }
}
