Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248528;
	b=KrVmxNvkLN/NdAZlzBqtLoj2L4f9dFTmfi2e3eC6EuecP4jOSElf83ybm4XesZS94Qfv
	 7RdJMivjEyTzs1CZZKXM9ET2xlGx/CZI2/YPQ5JoSxUTtLs6HVaysoAVIroXpdQOhq3oL
	 CVyux2D+E+VjcYzsjj81wkda34mKIp13R79iEOBMNlct/0bAtiN83FCL2tzcy9O3AzHOJ
	 uWXx4duDXuTbXFoVMoEIK8ZfsB7XYHXFw6guF+UT7WAjEyuy4VZl6k+XYsko4Gy0Vsfmt
	 KnU/jQW4krV1iX5aLQQuwpPtH/+x/I6fwXZkxbBalXLLiyf7TKZmsNp7l8IQ0d60T+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
	b=vNR9DaQqWwjI9r8QnplrabOejuBsKeAOWK5HA0SDkFtaQ0KZa6/ZI1DWzIWPdymlublO
	 +2nvG0hGYGNl25pSvcYyl76WbjQoWh4ahVcvUAuQAS17Lu5/VlAQ2S0Qlyl0SZibf2uFF
	 cuQYG0+LzHycpjDLiNm5ojOg4iBtHxpnr4Anz18ICBsnxpO1vlDtdduRHggM568Pr4yhQ
	 PvpLVh7h7YKig/PoW6tDg47c6h8PnMWMcjCd6AXv+jq8CD33A+Kt9QW4vKlevdsnQ3XVu
	 ziwxrxU4r4OkLBSoVWMZka6E4sb6G2WJExuX4fNxPgOFjoH2FKLmh+eIUjUi+YHQPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8tir4WT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A4C606A335
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 21:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A4C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8tir4WT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso126882485e9.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 13:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248526; x=1796853326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
        b=l8tir4WTzdCU3EOgVkGmyB+cSTmt+JW32lbp+fLTw6L7d5h5JCyZUzmz/2pThk4MVP
         bimcHGugwv+gLzpnpTs4Wj4IDk2I1yxN1J84VMFydbrNY4IJM5SRT1Wm940LQYM/6w3v
         Te2wGEX8dz/4Xj2jcWZ0YqXHkRFeGHZ2LFxbLWhaPvO6OtisHlyyyL1BehLF16ZB2iTu
         g7icLgAhXRQ5rQl4YWo/qcvWRgJfbruzaKCj5hXojNqOmOn1dLeRhXw+Uu14Vb6pFAcA
         pL4QkZj3l3Fy79VHRQ6apCfyMjdq1usBlC7T1r6p7WYkn5SEXsmBPsbsgLPphdA4JUB/
         YK8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248526; x=1796853326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
        b=krjl0r1a729O4EXKLe3xCoQBvURUKRf4m1KyQWqvIYbAVm05UxW4x5LW0XG9402aOU
         6scLXJddRo7e0X598s8OoHr6LxGhztsFZ55AOrRDji6A3bQydqa1MiWO3w5rUVh/rDke
         8Qvf+OOqRS2eUxKshKr19c+Ytw4wYPFXaAHsJfUInFogIEgJY0YlhKHLeItYJKzzmiI4
         tjXdd0mZO+7DCCrl7nXgR6SvuUM7gWUC5xVnkJFNakLMHMsIucTKqG1H7R1eAhny643h
         DfmFpVw6qrtFAc1hZxM6VRZ3ZiO9vXVPuxnGMvGu0bj/FYJiCOUSAWwkBMoWVqbsLedW
         +5kQ==
X-Forwarded-Encrypted: i=1; AL+hErEqgMyodzz3praO+PvyTr0A6t9ZFz5pZOWD/gZA8eREbaFnMYTub4XuGmS1AFRaLUqKj3RJsRXSKKQp@vger.kernel.org
X-Gm-Message-State: APuU4Z/MrhZgScAhMzuwCtxJHF9+4hXTZHF8+STw9jBoZ7Bb7IhBBc7h
	dDYYlZGUmFKKmf/bIcRFGpyUOOoWOLGQcCnzgUYv+bybngpTudRPN05v6J4fo8Gtvd0=
X-Gm-Gg: AZFdTZcdQKtTCF70PlyKfiuVTJxdGBm7bMOBdzVk+08/vv6zaQTh3RXbtpwZpp2UpzY
	I/c5870JTvSm0o9ZLAP7GMMbnetO37MibFgEfz+0URZ5TbvEUv+rmP+MAyBTu9I8euw3WtYQAQ7
	xxePg4sXlf1RLKPoS9nCh/zt7phzIu4mc2pYf/2D7Id/N+RhH6Loj1YuaQhnbV8eSAE/zz4gdbP
	4o1shxnDVtTjLJWjRlTTjKvcGvKwzbNUx4M2dbAqMwhv378yx0q+ubivLZow6L27uSSZNHD2+JI
	RxEGVgmVGJ41gL8/pK7dGooNcpuWInuVSR5/uXpYrWBDMEBba85rydiLJPoFWJq8wkOj5BSvrVw
	YiBThhEsLD0cDXkmjZSo1r9Sz3u2OQLTE1zE/Uh+3MaWXcm+dPa3/FgOrq8mg25guedA4v6h2Oa
	7T4u5wDd/DYDxZJEd0UeTE/bS7CzZzgsha5Nj9FrR6thH29k9QymLKhbdDsaF4NpGYXcjf+/tx6
	/i6YNubUIOJ488U77A5kH/FPVbxp1FdLdhP7+x0+nKKNE/SmSzgcVS6y/8wGZYhunwLdhwiZeCT
	lwe9KuU94f72gNP5rEPofGec1AiLvUTH6Vt9oQ5TO78BaIR71deHnYkCM41DtSeL2jRGOuF9UUo
	9HeVq5w7EXovY6Qbg0Q==
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr945250385e9.31.1796248525841;
        Wed, 02 Dec 2026 13:55:25 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm20948445e9.0.2026.12.02.13.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:25 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com
Cc: borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] s390/boot: cleanup dead machine_kexec_reloc.c
Date: Wed,  2 Dec 2026 21:55:23 +0000
Message-ID: <20261202215523.2183975-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 00cda11d3b2e ("s390: Compile kernel with -fPIC and link with
-no-pie") removed the only Makefile rule to build
arch/s390/boot/machine_kexec_reloc.o but missed the
arch/s390/boot/machine_kexec_reloc.c file.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/s390/boot/machine_kexec_reloc.c | 2 --
 1 file changed, 2 deletions(-)
 delete mode 100644 arch/s390/boot/machine_kexec_reloc.c

diff --git a/arch/s390/boot/machine_kexec_reloc.c b/arch/s390/boot/machine_kexec_reloc.c
deleted file mode 100644
index b7a5d0f72097..000000000000
--- a/arch/s390/boot/machine_kexec_reloc.c
+++ /dev/null
@@ -1,2 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include "../kernel/machine_kexec_reloc.c"
-- 
2.56.0

