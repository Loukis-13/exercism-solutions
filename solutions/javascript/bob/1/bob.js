export const hey = (message) => {
  message = message.trim()
  
  if (!message) {
        return 'Fine. Be that way!'
  } else if (message[message.length - 1] == '?') {
        if (/[A-Z]/.test(message) && message == message.toUpperCase()) {
            return "Calm down, I know what I'm doing!"
        } else {
            return 'Sure.'
        }
  } else if (/[A-Z]/.test(message) && message == message.toUpperCase()) {
        return 'Whoa, chill out!' 
  } else {
        return 'Whatever.'
  }
};
