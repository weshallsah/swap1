import React from 'react';
import { BrowserRouter as Router, Route, Switch } from 'react-router-dom';
import SwapForm from './components/SwapForm';
import StatusDisplay from './components/StatusDisplay';

const App = () => {
    return (
        <Router>
            <div>
                <h1>Cross-Chain Swap Application</h1>
                <Switch>
                    <Route path="/" exact component={SwapForm} />
                    <Route path="/status" component={StatusDisplay} />
                </Switch>
            </div>
        </Router>
    );
};

export default App;