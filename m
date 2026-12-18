Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B35A606A32D
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 12:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=M5uS2ZJV
Received: by smtp.kernel.org (Postfix)
	id 36B4C1F000DC; Fri, 18 Dec 2026 12:12:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797595957;
	b=Bat3l/kdKwurTC8cgHOxQBw/MZ/CAxyhVX8cXo6j8Xp8BkYzDu0Czof/wSe8BOMXN6Nf
	 rsx87z+PHHJ1RzUQL4jtaP8jxKa1ce3wCee50s5s9VbBny2DHZ+d/4+kxj9Xv55zRdbap
	 ho/CO9hwP7aTBNI1jn3MK2mVptvCOPR1ztgoXkokiLh6a4h/jLkbGj9OQmjw4N4VZ2SHq
	 +oBd150iYmkigKyGuV07kpA4I/9gaJ5ai9Lvf3Stefyd4i0BK7wG4gK1VzVjCfIfcGjos
	 wW3+ldM2nqDb/rQl2VvYBdFv6Pxcw1Yg9BxxZ7kQxTdsZaAvxlOsUm02+H829RjC+Pw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797595957;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=q6qBA6SoWE5RV5H3aNSrgjRLG6S/QFInUUJTzJLcVe8=;
	b=awkgeDHeVjz5mbVqMQo/M/ZJblUngBEwYfD3jrbqGws4xeoX1/J5vWiCwWvLclrC0EFr
	 Gafacqps/YIGCRNDkqe4+uca44n2low3u6OxxdhGKs1UOVLEOqGU4kGs1NuFJblS3Y8uD
	 nfV59ouGCwiMSJEb3duIexqIuowJljAaMsw5PiKYy7Y0VKGa+Ktj2vVrBrcQQT2ve8emA
	 Dbs7hXiEu0mxyshfA3D44aLswjh8mFQqwgG7ykl3zV6ZpDRnOP1V6ZhJahNnxt7VrMp1u
	 mn5ZoaG5sjrhJKLb430U2lF3cGyIUti/X/P76jzdhvmBYLa4DHO1gHmyF372MfYfe1Q==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=M5uS2ZJV;
	dmarc=pass header.from=passmail.com;
	spf=pass smtp.mailfrom=passmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
Received: from mail-200169.simplelogin.co (mail-200169.simplelogin.co [176.119.200.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 710941F000DA
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 12:12:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=M5uS2ZJV
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 710941F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=passmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=passmail.com
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797595949;
	cv=none; b=dv4fJ0QolucrAFXlCZUCHB6ZhI+USV8KjP+2ZP1KzHh62XhgWIXlPquIRBRKUbodzqOu9IFUMnrGHeP7rwOmC8uXOX4aA+CD5rROu+OXE+mDrMUWToSzlgkhnigEhemW098FOsuc1qYYUjFMGQsO97RTpoSu4+qOTR5iaZ72x3UKONV5JBkA4+JmUWOGEMGyL+bN7+lDc1o9x0wefeyrFde/jGe/dx0xubps2X02z3olNbIhChGSaf3ZdNFaVwfedkgMzuldvLDAR881Dp8+JVLhupyR3Wa+c2QEd8QTX+/FdrqmsBQzctmC4sEQONQowg6Tv9fWlRWhuBziFW9ztg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797595949; c=relaxed/simple;
	bh=fz4Yshbm+wxNw7f+NAc6syy4DENxen9umXIdMohHGfY=;
	h=Date:Subject:From:To:Cc; b=Zrk6/ENb5WjXUkAtmRw+8mxBC6i/m/HNY8RES6LVMV30IjePEPz90MdE9KkHjYZHzAFzbN+rMaywVu3+8GA0WhEE3r0vNvUrPk63BgH2hiAzwPRiTEF6kk/ruEv+3EsZf8banr2Vw5v94QYMPN7JA/RTd3DNtTXUjdgg4BfRVwsEanWyf8zI3D79gmrpxiYAF2l0ytBXYw5KyFPwNGJx9/sjjUSb0ea/+09o+P72GYyKJqGl5T2rmOc33zH+Tx/rsHiXg+acItXRpkGbRZN8G9ExTkuk4I+HXIWw5/6BdXE1XTBuOehhRq+Cb84PHb2ruxXJog7Uv94zvh5cjhEN+g==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=passmail.com;
	s=dkim; t=1797595948;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q6qBA6SoWE5RV5H3aNSrgjRLG6S/QFInUUJTzJLcVe8=;
	b=M5uS2ZJVeWMGzJEe8x8CtSZ3zcHGo+o2hlqCx3EouMuHnpiBmoMGm5saGMJQmkU86uA0f4
	+2qq/CtgZzyaw2UZTvGbxVFgCq8qUV95ZTNBgu+mnX0b6KUB+3JHQD+6xtDDv/aU8rKonO
	PH/K812TIwOZmGB3RGOKC5WvuDrznjk=
Date: Fri, 18 Dec 2026 12:12:19 +0000
Subject: MT7927 (MT6639) Bluetooth firmware missing from linux-firmware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: lk.gzpc0@passmail.com
To: chris.lu@mediatek.com,sean.wang@mediatek.com
Cc: linux-firmware@kernel.org,linux-bluetooth@vger.kernel.org
Message-ID: <179759594709.7.14640405981988203539.1872524480@passmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1872524541
X-SimpleLogin-Want-Signing: yes
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris, Sean,

Thank you for your work on MT7927 support in Linux! Wi-Fi works out of
the box on my card, but Bluetooth doesn't, because linux-firmware is
missing the file that btmtk requests:

  mediatek/mt7927/BT_RAM_CODE_MT6639_2_1_hdr.bin

The MT7927 Wi-Fi firmware was added in May, but not the Bluetooth file.
A community submission was closed, and as I understand it the file needs
to come from MediaTek:

  https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/946

My setup:
  Card:   MT7927, PCI 14c3:7927, Bluetooth USB 0e8d:6639
  Kernel: 7.3.9
  Distro: NixOS 26.05, linux-firmware 20261124

Without the file, Bluetooth is unusable and the USB device resets about
2.6 times per second:

  bluetooth hci0: Direct firmware load for
    mediatek/mt7927/BT_RAM_CODE_MT6639_2_1_hdr.bin failed with error -2
  Bluetooth: hci0: Failed to set up firmware (-2)

With the file extracted from ASUS's Windows driver (build
20260611041233), the controller starts normally, the resets stop, and a
Bluetooth speaker connects and plays audio.

Could MediaTek please submit this file to linux-firmware? I'm happy to test=
 any build if that helps too.

Thanks,
Samuel.

