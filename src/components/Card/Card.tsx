import React from "react";

interface CardProps {
  title: string;
  children: React.ReactNode;
}

export const Card = ({ title, children }: CardProps) => {
  return (
    <div className="vega-card">
      <div className="vega-card__header">{title}</div>
      <div className="vega-card__body">{children}</div>
    </div>
  );
};
