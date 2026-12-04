Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369454;
	b=dfIbY2OysTK66gxrJd5ZO1MojaO+bLXvvUMguEaZuUp+aIMMybfVbkBBr0SaCcoAw6nI
	 j7aAUY7cpKq12rAQS60/numvK+cMLThGZktk4S3OtY3b/4FfrenAuW69Cx6GMq59V+UxP
	 GKXif1kZV3VZRFVSia/dQQhcC2/9AY6RIBQxv6kdxjgnbgQwKm4JrZCcQK3aO0OXf5LeE
	 Kz0UFvDds//63f2K0JwP7bLdO+iLRud3j+6yIWzH6n+McHkQNQI0VMdukSKG2agxKYL+p
	 44fOqxbscqTtejyiWxGXwSxdmztX3rN2CBcVF1O7xIp6D0k5JkH+PGhJUHHF7bGIa+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369454;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=q74UCFsTGhUZgdd9hj18RplT/vt66DsRoTNojR1rMoBYppFVX+825v3h5zaz+P79eTec
	 83lkar1xdQzGxobwBcvPZtbI3m682YR3RhMJU4ghaYe8WFDY4Ro8J2dL1YjFBPGZC/XJH
	 tGBhREpErArXP38Cv42bWMdvKLiAhe0DhMPA+In8ZXdPNF0KxEf4CB22jhW16iedCx5Ja
	 Wib3Hh7h8uZXCpT9N6WT4tR4lmXzsMganuosxSy1iCe0IhXhvRAENe9YcV2uALcpqh1VN
	 L1MrCObBK2NZGbvvFuLBQrNeBEYGSBt/hsss6LArICDUWtL2tEW4B+SPOZu/Ky+i37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="cz/jm35y";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF0E60A2607;
	Fri,  4 Dec 2026 07:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF0E60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cz/jm35y
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=x3eLvFn+dkH9mDWlXPQZBOa/Ta7Uh7zvI2xXk/BuuYBxgrNRuM9kLAVw5UnZgKsYBTgwgU
	pO33HOLEJr7YCClOLKNyPmjKXEGqAYFfR6uqVOVNzIZQt7ODC7sqjdfrfSorqmnGDOl/q+
	Mno6APHZMsI9k2RXVcPPwARqoFHuNNEp0BHZQ1KYZRATPCEj9C6Z399uChaoCrbrRiPrke
	kVgu0GlETqvdrinU8OikqAEqemkYCBIiW2dGf9V6KRLAdTqoo1UdoqcJyyuQHKZTpiqrDx
	I/PQq91pc4qix6XnW+c8ICsKC5xV2qjZCdSnWi6FBbi22GGe2xB7Fp2jqp1gzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=cz/jm35yt4DAyfb0DK7txCtDF+ACuMLCfQ/Xvj8fShShAPHjinXk+N9v1nkPHRgJpVaO5/
	alT63MDHG4qeOCBA==
Date: Fri, 04 Dec 2026 08:30:35 +0100
Subject: [PATCH 8/9] s390/vdso: Directly include the generic vDSO
 implementations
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
Message-Id: <20261204-vdso-generic-include-v1-8-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1454;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=JnGOR5wxBu2+iTye6zNKrBN6FfyPJ7tt7LorDpwShBw=;
 b=Gh8oLyHCQBTRV9H8Gfv2Uc+94wl5JgOn/yxA2FXTyL6Zivs2qLn1Buip9+GJjOo0Fi1Ysgji0
 LGDOFl2nXVbA94USXpV0b/VwasIbUZS087PtRFdDG/uFulg5TcpOuXr
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

gettimeofday.c already used this pattern.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/s390/kernel/vdso/Makefile     | 4 ----
 arch/s390/kernel/vdso/vgetrandom.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..8c43fde99151 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -10,10 +10,6 @@ CFLAGS_REMOVE_getcpu.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vgetrandom.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vdso_generic.o = $(VDSO_CFLAGS_REMOVE)
 
-ifneq ($(c-getrandom-y),)
-	CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 # Build rules
 
 targets := $(obj-vdso) $(obj-cvdso) vdso.so vdso.so.dbg
diff --git a/arch/s390/kernel/vdso/vgetrandom.c b/arch/s390/kernel/vdso/vgetrandom.c
index b5268b507fb5..dd7e0fd50d44 100644
--- a/arch/s390/kernel/vdso/vgetrandom.c
+++ b/arch/s390/kernel/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
 #include <uapi/asm-generic/errno.h>
 #include "vdso.h"
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
 	if (test_facility(129))

-- 
2.56.1

