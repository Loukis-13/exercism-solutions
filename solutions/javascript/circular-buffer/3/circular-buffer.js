class CircularBuffer {
  constructor(capacity) {
    this.capacity = capacity;
    this.clear();
  }

  write(value) {
    if (this.capacity == this.buffer.length) throw new BufferFullError('Full');
    this.forceWrite(value);
  }

  read() {
    if (!this.buffer.length) throw new BufferEmptyError('Empty');
    return this.buffer.shift();
  }

  forceWrite(value) {
    if (this.capacity == this.buffer.length) this.buffer.shift()
    this.buffer.push(value);
  }

  clear() {
    this.buffer = [];
  }
}

export default CircularBuffer;
export class BufferFullError extends Error {}
export class BufferEmptyError extends Error {}
