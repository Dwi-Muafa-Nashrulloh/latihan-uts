import { describe, it, expect } from "vitest";
import { batasSks } from "../src/batas-sks.js";

describe("batasSks", () => {
  describe("kriteria penerimaan A4 dan kasus batas tambahan", () => {
    it.each([
      { label: "A4-1: IPS tepat 3,00 mendapat 24 SKS", ips: 3, hasil: 24 },
      { label: "A4-2: IPS tepat 2,50 mendapat 21 SKS", ips: 2.5, hasil: 21 },
      { label: "A4-3: mahasiswa baru tanpa IPS (null) mendapat 20 SKS", ips: null, hasil: 20 },
      { label: "A4-4: IPS 2,49 (di bawah 2,50) mendapat 18 SKS", ips: 2.49, hasil: 18 },
      { label: "Tambahan: IPS 2,99 (sisi bawah batas 3,00) mendapat 21 SKS", ips: 2.99, hasil: 21 },
      { label: "Tambahan: IPS 0 (batas bawah) mendapat 18 SKS", ips: 0, hasil: 18 },
      { label: "Tambahan: IPS 4 (batas atas) mendapat 24 SKS", ips: 4, hasil: 24 },
    ])("$label", ({ ips, hasil }) => {
      expect(batasSks(ips)).toBe(hasil);
    });
  });

  describe("masukan di luar rentang 0 sampai 4", () => {
    it.each([
      { label: "IPS -0,01 melempar RangeError", ips: -0.01 },
      { label: "IPS 4,01 melempar RangeError", ips: 4.01 },
    ])("$label", ({ ips }) => {
      expect(() => batasSks(ips)).toThrow(RangeError);
      expect(() => batasSks(ips)).toThrow("IPS harus di antara 0 dan 4.");
    });
  });

  describe("masukan bertipe tidak valid", () => {
    it.each([
      { label: "NaN melempar TypeError", ips: Number.NaN },
      { label: "undefined melempar TypeError", ips: undefined },
      { label: 'string "3.0" melempar TypeError', ips: "3.0" },
      { label: "objek kosong melempar TypeError", ips: {} },
      { label: "array kosong melempar TypeError", ips: [] },
    ])("$label", ({ ips }) => {
      expect(() => batasSks(ips)).toThrow(TypeError);
      expect(() => batasSks(ips)).toThrow("IPS harus berupa angka atau null.");
    });
  });
});
