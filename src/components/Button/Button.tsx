import React from "react";

interface ButtonProps {
  label: string;
  onClick?: () => void;
  variant?: "primary" | "secondary" | "danger";
  disabled?: boolean;
}

export const Button = ({ label, onClick, variant = "primary", disabled = false }: ButtonProps) => {
  return (
    <button
      className={`vega-button vega-button--${variant}`}
      onClick={onClick}
      disabled={disabled}
    >
      {label}
    </button>
  );
};
