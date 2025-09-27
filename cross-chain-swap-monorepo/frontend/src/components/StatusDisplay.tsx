import React from 'react';

const StatusDisplay: React.FC<{ status: string; message: string }> = ({ status, message }) => {
    return (
        <div className={`status-display ${status}`}>
            <h2>Status: {status}</h2>
            <p>{message}</p>
        </div>
    );
};

export default StatusDisplay;