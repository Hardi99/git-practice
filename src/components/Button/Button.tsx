import React from "react";

interface ButtonProps {
  label: string;
  onClick?: () => void;
  variant?: "primary" | "secondary";
}

export const Button = ({ label, onClick, variant = "primary" }: ButtonProps) => {
  return (
    <button className={`vega-button vega-button--${variant}`} onClick={onClick}>
      {label}
    </button>
  );
};
