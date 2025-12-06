import { NativeModules, NativeEventEmitter } from 'react-native';

const { RNFeedbackFormModule } = NativeModules;

class FeedbackFormManager {
  constructor() {
    if (RNFeedbackFormModule) {
      this.eventEmitter = new NativeEventEmitter(RNFeedbackFormModule);
    }
  }

  /**
   * Show the feedback form
   * @param {Object} config - Configuration options
   * @param {string} config.primaryColor - Primary color for the form (optional)
   */
  show(config = {}) {
    if (RNFeedbackFormModule && RNFeedbackFormModule.showFeedbackForm) {
      return RNFeedbackFormModule.showFeedbackForm(config);
    } else {
      console.warn('RNFeedbackFormModule is not available');
      return Promise.reject(new Error('Module not available'));
    }
  }

  /**
   * Dismiss the feedback form
   */
  dismiss() {
    if (RNFeedbackFormModule && RNFeedbackFormModule.dismissFeedbackForm) {
      return RNFeedbackFormModule.dismissFeedbackForm();
    }
    return Promise.resolve();
  }

  /**
   * Listen for feedback submission events
   * @param {Function} callback - Callback function that receives feedback data
   * @returns {Object} Subscription object with remove() method
   */
  onFeedbackSubmitted(callback) {
    if (this.eventEmitter) {
      return this.eventEmitter.addListener('onFeedbackSubmitted', callback);
    }
    return { remove: () => {} };
  }

  /**
   * Listen for feedback form dismissal events
   * @param {Function} callback - Callback function
   * @returns {Object} Subscription object with remove() method
   */
  onFeedbackDismissed(callback) {
    if (this.eventEmitter) {
      return this.eventEmitter.addListener('onFeedbackDismissed', callback);
    }
    return { remove: () => {} };
  }
}

export default new FeedbackFormManager();
