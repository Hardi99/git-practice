import React from "react";

interface InputTextProps {
  label: string;
  value: string;
  onChange: (value: string) => void;
}

export const InputText = ({ label, value, onChange }: InputTextProps) => {
  return (
    <div className="vega-input-wrapper">
      <label>{label}</label>
      <input value={value} onChange={(e) => onChange(e.target.value)} />
    </div>
  );
};
