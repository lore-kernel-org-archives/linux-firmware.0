Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8952606A31F
	for <linux-firmware@archiver.kernel.org>; Fri,  1 Jan 2027 04:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSpI1Ygm
Received: by smtp.kernel.org (Postfix)
	id B2D181F000CA; Fri,  1 Jan 2027 04:47:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798778840;
	b=3a21htAuX5kWFUjSqv2UCSigaYMArzSA1YSvY3uxkCJEh1bBp2RBG7O00+xAPwKMqUiD
	 gsSy4Xaw1dwFwW4t9ZjsUgz+WODtdtVbFcMEMBHudt9UUEVXeBcQKUf87A6ZxZmvNEk6f
	 sZyiaGf5AVllMC2evTHjaKfU0PxkU/IGTmngovHuY2Kd7F+mmlU/KIKLnGTsULiZSv1G5
	 VsHYxeuwqOePSHcSl6J2SD1R+JhK48lI2uq6nQsbCStDMhXHNORaD2fSTX3jSt7K0RdQC
	 4iEdbJH+vvrKl4rM4CNArc/L999/pu7TEwoqjCCuvo1yk4csKjl1ouBDZCEfPsYSgyg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798778840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3EYFPA2WMJLfVpcCOSYjf09AqbM+JNuHbLBNK9eVkdo=;
	b=C0MBtq5lEcgfoKixvO3sIYKQjIBrOSLIWtKVUrxMwukZBTiTVk7sCkiUNQf+W5wAIHzj
	 hn74JFfh2n45VMSs/8aXo5Bw2q0qM+mRBAMUyorRvK/4zwZ5Sm8f3ZVQY+KT83PSV4L1h
	 T+SpmBZTwY7gyphdBnO5nqKoNYgXXNlBwk8qSh36OEcEeGaMEeQw7GMdmEfVJRP1rCGEO
	 loAWeAAcXCL227TEHVod/h2EuUaFhTEDSbcJVWSrc03tRiNuMdEQPeyX01M1kmb5rCm3A
	 LwPf6QBLU77GqZ6H5oyxqByqNG4cQkDRtHakVzNwIdTFS86Bl73Lq3PB6fYFobhAW1Q==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSpI1Ygm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 198621F000C4
	for <linux-firmware@kernel.org>; Fri,  1 Jan 2027 04:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 198621F000C4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSpI1Ygm
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-682747a729bso2694414d50.0
        for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 20:47:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798778839; cv=none;
        d=google.com; s=arc-20260327;
        b=GxOdTpv91JLC1yr5DaKwvcGFfBjpieSGQcq2DVaGX8/TaseoTVI6FNTppvf9VmW/23
         lMqofHOwZy6hh1vqE52lHem56qqBzC1D1VR9Zzb+REblo6eEDMqILcY+H/4uJJ7ebSVI
         cmm26zBr2j5ROfeAYCwxPuZBY0a13x6AbfdrIKv6L6EMzVO9pkDxdb4Xj3P+Cvt4MbMg
         WGARh6hpqH3HMrfv0BUnQBBhpXOcyfF3WT+85LqInO6Fct6EaEuYh0ejHcqwRMkm1XxB
         rOuwEDQhd92dxox1CemrsSViz8rhJ+F2eNvhIoH5qaZ0ypMzqDVKEEF0oPKchfacBorY
         /AKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3EYFPA2WMJLfVpcCOSYjf09AqbM+JNuHbLBNK9eVkdo=;
        fh=JkzIYIS6S6D++QnKqB2XFctDvPfsXz6/PEAE9+yRm7k=;
        b=LXkJceS65j6F70vH96ZMtOTRhbkdoGCxh4aoHEL2JNiSnMUvTB/XHgY9de0iJsP/rY
         +ltB8wiMIvXQu8o4f/HRA3xqmKmZOAYZvw6PnONGA3kaIfheXQOZi8oDX+JHrw1Y4cPI
         8RC2w20HvNCxgHkS30omOB1oqMdYTCXGg638Xd1CCy9gAYCYcZPNHjRyDl9cYsLgAZ9a
         kSOuklF3vzbCzWyo0c+LY8S+Tp5jvts6Ku+gi1i65v2snvzPiZ8huzNmgQ9ddeXat8lI
         wKuL3PEI6GUt/yn/dmiWvo5gPZdb3DKiQvYr2AuTRCFuYEE8c16wfgoEOUsYMpokzfif
         f4Qw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798778839; x=1799383639; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EYFPA2WMJLfVpcCOSYjf09AqbM+JNuHbLBNK9eVkdo=;
        b=xSpI1Ygmw+XzvWNqoL0tswriQO2oiyEQ2GjSAe2sVw5fxhV4zv22sB6795Igm20K0e
         DgKXozkS4nxRpngCvlmW3PCE5O7o16vi/GS62y3zXxBzlbT9fEpZv4qMe/jvRLoJa3wB
         IAT5jrGbo/5pLw6/3Ax052ANVu0FW7TEvyGmBxpNZR8HeuK6dyrO5j4b04p2M5WDO9Ou
         +fVlm8xq4OC47vJD5IYhr1u8fz2+UYbW3dwCymL4DuXqWQeoFD3ggC+MjngJ3C3kdaOV
         hACGTVXrQba1IOfPLHEaWq2XzyMwCUEwRarp4QRBugOPc8wNUR0sPDl3iIxra751VLe2
         MFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798778839; x=1799383639;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EYFPA2WMJLfVpcCOSYjf09AqbM+JNuHbLBNK9eVkdo=;
        b=NKUj/WquEMBd7wAPKFuKd9sdQjGo8ggUbthtxUuXuOjzAc7IvECN6sFkLE58aBl16j
         4C6imsw5QqcknsVLPFreVNkFlcvVsu0IEXZJGle+nshd0AFdJTMseH0IvSgZ5eFNv9mB
         bbTLJB6lPmYnsqhm5stmXyciMOhgVxo5eac71qkqC2jFNF6vbHLAoUTHSBQ/LPPoahtd
         eqZTFjXrXlNRUj7W3/3T+ZDYwBJElwKN9IqmPJoTDkupeZApRerpstZmldi5Pzz8KDn/
         rZHOO2++DI4bU6rfqLHvCw54mQBD2RyPt616G5K9RLODpYuRkjiCydoCju74U6ODtDKu
         J2hA==
X-Gm-Message-State: AB4q+uFFN9OyULNTcTt5ZaocvdG5bG1ynxbguVlVOqSOY69AlCpnsjUb
	JOrNcvxd/z+dgs3p0yNhDegh3Nk+ZMpnqxxAH5/2FpMz97cvdZk5YcwKrvKSvZ5ZeuRTaTMO/IL
	8xjv4Z8ltZ4I9EHDW5OyIxFsohJp3S7uz3VGXOIVFCECK
X-Gm-Gg: AZFdTZd/cukK4oDbq6TCFSMDqJXNkVGCX7C6MhNB48iJkNJbdR+mQACnslAbkNIJWqj
	uZoTSM7ToArNTsOGf8UW8DrF3PhWlKn11UjJBAJcyY5YnF+2JSZVJnBjXfCm1yUtx+slBf0N04E
	hvdwQsuYYXGSnM04yqFHV/mFjM8jyYAdW1PehYtbPAtGHTyIql8p/Mhr5N2NXAMaFeVq5R58qLO
	cxjtkPZSZbAVgyFoURTaI1q43blXFcZqUJ+kpOOsCteskdcKcGQAbaOaYjCN8zfMmdYpVIoOQje
	EJdv93WcCAvXXqyY2CgHrcy8Un+fFXEVYUapbA08lLrbe2GUfVYeGaiJoMbl30dQdxAPAuq9t+8
	5sGvguMoUkKLAgb5y/cN8wFb0Y11/zAVJZYByBvCUjlOyMcHguoc3969EvkIq+bP7dTEPhSdE
X-Received: by 2002:a05:690e:134a:b0:682:5874:14b0 with SMTP id
 956f58d0204a3-6825874159emr3677920d50.111.1798778838971; Thu, 31 Dec 2026
 20:47:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 20:47:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Cristian Velasquez <cvelas1000@gmail.com>
Date: Thu, 31 Dec 2026 20:47:18 -0800
X-Gm-Features: Aa3M54rbyhpLQM0oIcVQpTAEXzOvUnKxzpSpwZnr-PTQ9dCimNr_e7LAunGv7_0
Message-ID: <CANqZBDkZ9ZZDZM2zL+TH5w0ZyMyRfS2UPkKXWBPUMtAJi9F4Dw@mail.gmail.com>
Subject: [BUG] rtl_bt/rtl8761cu_fw.bin is truncated at 252 bytes (9,988
 trailing zero bytes), skipping rtl8761cu_config.bin and all 9 RAM patch hooks
To: linux-firmware@kernel.org
Cc: max.chou@realtek.com, hildawu@realtek.com
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Summary
=======
The upstream rtl_bt/rtl8761cu_fw.bin blob currently shipped in linux-firmware
(verified on Arch/CachyOS linux-firmware-realtek 1:20261224-3, matching
upstream main) is truncated mid-function at 252 bytes (0x00fc) and padded with
9,988 consecutive zero bytes.

Because the patch entry routine expects rtl8761cu_config.bin (55 ab 23 87) at
offset +0x288 (648 bytes), the truncated 252-byte upload causes btrtl to place
the 11-byte config at +0x00fc (0x00217cfc instead of 0x00217e88). As a result,
the firmware's magic check fails and both the 11-byte config (0x00f7 = 00 00)
and all 9 RAM patch hook installers are skipped.

Affected Files & Hashes
=======================
- rtl_bt/rtl8761cu_fw.bin
  - Raw size: 10,296 bytes (0x2838) (306 bytes .zst-compressed due to
97.5% zeros)
  - SHA-256: 525bfa5ab9a3ed74b788f9ac494467c522a436c1bc5290ebcb05c7f920533c09
- rtl_bt/rtl8761cu_config.bin
  - Raw size: 11 bytes (55 ab 23 87 05 00 f7 00 02 00 00)
  - SHA-256: 3142c2732470e4edcdb68edf58cc505b581e38d56b3ec09c64eddcb1d5099507

Binary & Thumb-2 Disassembly Proof
==================================
1. EPatch v1 header (0x00..0x2f):
   - Magic: "Realtech"
   - header.fw_ver: 0x4618d3f3 (little-endian bytes f3 d3 18 46)
   - num_patches: 4 -- all 4 table entries (chip_id = 0, 1, 2, 3) point to
     offset = 0x30, len = 252 (0x00fc) (0x0030..0x012b).
   - Bytes 0x012c..0x282f: 9,988 consecutive 0x00 bytes filling a 10 KiB slot
     (0x30 + 0x2800 + 8).
   - Extension footer (0x2830..0x2837): ff 33 01 00 51 04 fd 77
     (project_id = 0x33 / 51).

2. Thumb-2 disassembly (llvm-objdump --triple=thumbv7em-none-eabi, RAM base
   0x00217c00, RAM limit 0x0021a400):
   - Entry function (+0x00..+0x7e) loads r4 = 0x00217e88 (base + 0x288 = 648
     bytes expected patch length), logs via ROM 0x00000e90, and writes build
     date 2025-09-08 (0x0908 / 0x2025) to [0x002c0016] / [0x002c0018].
   - At +0x24..+0x36, entry checks r4 < 0x0021a400 AND
     *(u32 *)0x00217e88 == 0x8723ab55 (55 ab 23 87). Only when this check
     succeeds does it call the ROM config parser (bl 0x0020a000) and 9
     patch-hook installers (bl +0x220..+0x270, all zeroed in the file).
   - In kernel dmesg, btrtl logs "cfg_sz 11, total sz 263", placing the 11-byte
     config at 0x00217cfc instead of 0x00217e88. Thus
     *(u32 *)0x00217e88 != 0x8723ab55, bne +0x78 skips both the config parser
     and all 9 hooks, and the dongle continues running unpatched onboard flash
     firmware (0x719ceee3, Mar 28 2025).
   - Smoking gun of truncation: fn2 (+0x0a8) and fn3 (+0x0da) load PC-relative
     literals from +0x1e4 / +0x1e8 (zeroed out); fn3 (push {r4, lr}) is chopped
     off mid-function at +0x0f8..+0x0fb (blo +0xe2 at +0x0f8; mov r0, r3 at
     +0x0fa, bytes f3 d3 18 46, missing pop {r4, pc}), and those exact 4 bytes
     of truncated Thumb-2 code (0x4618d3f3) were copied into header.fw_ver
     (0x0008..0x000b).

Comparison with Official ASUS / Realtek Driver Behavior
=======================================================
Inspecting official ASUS USB-BT600 (0b05:1d70, RTL8761CU) drivers released
2026-02-11:
- Windows v1.0.13 (DR_USB-BT600_v1.0.13.zip) ships a 1.11 MB RTBTCore v2
  SPI-flash OTA bundle (rtl8761c_mp_chip_upgrade.dat, build Mar 28 2025,
  version 0x719ceee3 -- already flashed in retail dongles).
- Linux v3.1.07 (DR_USB-BT600_v3.1.07_Linux.zip, 20251017_LINUX_BT_DRIVER)
  ships an older Sep 18 2024 OTA bundle (rtl8761cu_mx_fw, 0x45d17e10) plus
  rtl8761cu_mx_config (byte-for-byte identical to rtl8761cu_config.bin,
  SHA-256 3142c273...099507).
- In Realtek's rtk_misc.c (lines 2872-2916, 3440-3451), when needs_hci_upgrade
  (vendor HCI cmd 0xfdbb) returns <= 0 (flash already current), Realtek's
  driver discards the OTA bundle and downloads only the 11-byte config via
  0xfc20 so 0x00f7 = 00 00 is actually applied. Mainline btrtl + the truncated
  252-byte rtl8761cu_fw.bin fails to apply even the 11-byte config.

Request
=======
Could Realtek maintainers please:
1. Upload the complete, non-truncated 2025-09-08 (or newer)
   rtl_bt/rtl8761cu_fw.bin EPatch RAM firmware (project_id = 0x33) with the
   full 0x288+ byte patch body and valid header.fw_ver?
2. Confirm whether the complete RAM patch (or a newer RTL8761CU patch) also
   resolves the dlen == 252 (usb_len == 256) ACL TX HCI_EV_NUM_COMP_PKTS
   credit-leak bug reported to linux-bluetooth on 0b05:1d70 (flash 0x719ceee3)?
