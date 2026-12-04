Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369450;
	b=YCcBlO/6qBfTg3PpNDu/RdXKChcKMQ5T4aP7oE2VL2RoFMzho9fzFR9AACuul7ah2ZVB
	 nJAFafnxr6V0gIyl+607lLGdN49bYAaZEqsCRjpiPMf+kpFLe+E8MkISqzKdhE3zVZ6uZ
	 WB4Xpq/N+fHN+Sg5ySjsQXnFRsEZ+8XWIXnF0FNiV6xZcNFKzNQP4nexWEGLuFXKpUVDT
	 m+9wXDsqs+PRHgENBawJLjSt/ArwSWTwd7Cv8VizsH7imU692/dRYhYITQoF+NpFIWnWC
	 p9gl/FDis8YQRGI8jnBclMbbjSdojVgfSJXaPuLyPvklCOMORHRM/O6Ux7dDwxyRWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369450;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=rLP5jokLFI0Vf1sWDCDp8CvlFqdpUcB1axIINBMxYZfOqGrjB8uYH0p6cXAlY5SyksDN
	 Jq4Nq/1RgJWdSerIQJzcKoxC13+MDx8dW2lJqI7liN87s2a8o8gyGwFW6WJWmfF4GGN8x
	 1cpJzZU8Uqb0PjQWBUexvIKXunvb4kPr/oLiUbuCUGS4w9FJEg0LnIAcMM+w2vL47YMBR
	 VIiJGEeUMX+2SN0ko6gmDjGQzbihTJf4IoVS49A7HcV7NOByQdwrp5oJdoAMf/wdRE0Eo
	 BUJCLmFaZkscOv5NCebTy/RFEFTlIHo9ZAdA2cZgJMRMdLCu/ROZNOJjHSnj/rZ01FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E2B606A335;
	Fri,  4 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E2B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=U8zj+5BvQsPpZP9hVXy5CFUPx8mYNQ2hRKp+Ev2Pge+KOrJeQkrNkIer/6PHYomdvJQYck
	cioi/5v8Ef/iPhZR1htYyzVF6oYNhWaBb4gJ/cXzHZ+cXVd5DY4dzRkYPmCtOsK3YHq7B7
	w0Vkmj773+DESRQsVnxtrR7ocfaiddqsrUd8fpcdsBTvwni+9rkRVzCg629P7yJ1c8bZQW
	3XinIj8nLg6x4Iim2kX8yjuQ4aTao5vFlkQiuq5sEpoDrD+gkuihxnnnG/ZHdlHA9XFXF4
	U+SjsH3FZz46IviRmFqLR56j/iW0g+7hSW7fWWreZsty5fLLrqwF2eryqLvKMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=2fAXk9qheEKyFNhsoikmbnFbZRSjGo88zzoFWGjCumrxQb1Bu2mCjT8dgYfxqkNciiBDrQ
	304l5LQ87Xu20RDg==
Date: Fri, 04 Dec 2026 08:30:28 +0100
Subject: [PATCH 1/9] csky/vdso: Remove all gettimeofday() remnants
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1166;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=P1bBpiVY/SEYbt+H7ZyVFUAWqX0Sm2B4mUcTfRXPTUs=;
 b=Voh8OOp7KZwfrG2/WkL1FQEysLk7Wf9RYNRDs+QiqmHzmIhX94uP61uksM0WxNS0DlisG+3by
 g+mWwXmMc1HCe+X/bBt6cY6OJJRuJvYyRjuEa8jBATI8Xjw2GqyCPel
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The CSKY vDSO does not support gettimeofday() anymore.

Remove the remaining, dead build integrations.

Fixes: cf12469600fe ("csky/vdso: Remove gettimeofday() and friends from VDSO")
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/csky/kernel/vdso/Makefile | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/arch/csky/kernel/vdso/Makefile b/arch/csky/kernel/vdso/Makefile
index a3042287a070..77c70851318a 100644
--- a/arch/csky/kernel/vdso/Makefile
+++ b/arch/csky/kernel/vdso/Makefile
@@ -1,19 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-# Include the generic Makefile to check the built vdso.
-include $(srctree)/lib/vdso/Makefile.include
-
 # Symbols present in the vdso
 vdso-syms  += rt_sigreturn
 
 # Files to link into the vdso
 obj-vdso = $(patsubst %, %.o, $(vdso-syms)) note.o
 
-ifneq ($(c-gettimeofday-y),)
-	CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ccflags-y := -fno-stack-protector -DBUILD_VDSO32
+ccflags-y := -fno-stack-protector
 
 # Build rules
 targets := $(obj-vdso) vdso.so vdso.so.dbg vdso.lds vdso-dummy.o

-- 
2.56.1

