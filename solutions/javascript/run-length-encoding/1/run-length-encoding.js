export const encode = (str) => str.replace(/(.)\1*/g, x => (x.length > 1 ? x.length : "") + x[0]);

export const decode = (str) => str.replace(/(\d+)(.)/g, (_, c1, c2) => c2.repeat(c1));
