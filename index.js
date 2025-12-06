import { AppRegistry } from 'react-native';
import FeedbackForm from './src/FeedbackForm';

// Register the component so it can be used by the native module
AppRegistry.registerComponent('FeedbackForm', () => FeedbackForm);

export { default as FeedbackForm } from './src/FeedbackForm';
export { default as FeedbackFormManager } from './src/FeedbackFormManager';
