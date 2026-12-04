Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369452;
	b=dwkM+NZf9O/AFqG473OAcDqURu+FJbQC8oyUIx4LdKJqZTIZbtLCeiY8NbKLIQtedqvB
	 HYdOTEG7lLjBnaDIqbUb36l61oyDuOpIx6Z1iwG/QNb9CBY32HziaXgunykr1d25AkTCq
	 52WascoWzzhbBc64A8Vv4C9yBudMHQQrCf52oSC7/PaMDQvHMKBpAk+CVcyRXuc/Psunm
	 7j8mDqbIhHeczO+BapzVGTn9T6v9bKNyqaKKznlsuCdxZkEDl/p0/nSPjbMXBcuH7PzUu
	 KZWfmzBFuoXyNQq1ZdjDM6bV6F/WombiIyc5rKFkm/6hsJl7YCc3ZJvOxrIibVOCWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369452;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=Hjpz3R2QqbIxYTR6xKUbLH7a1UbizGvfsVqJxeet7rUoPtxHvXyxJqh1jlcv0fDxU2hf
	 yGRWPx8q8q+x+tWX2EI9R5BhC9DVlw7CnEDgbPDp1R1BpEaZa0VZ6AaFghL68iGDM7aD8
	 8K3YUhQqQAdpo4dUg+qtSH/Ufpz+WLxJ2iBn+pzffD3XRaakX/VUGK/I+/fMAgZCvNyXy
	 ZNEW9MxalSnozoltC3wJc4hWel5NxVKNEiKmBd4Wcv/9LgiHOyT86yBgaI4NtKglUlR1b
	 rEu1DCy6fRa8yyDIz4wejHu79GgJZnOBaICqivs3ZdCBnO/jn0ykRfYTyR7eBazOp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAAD606A33B;
	Fri,  4 Dec 2026 07:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAAD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=PNrF7soJ3U8OGsldTdofjcHFa9HOZpif5xfN0w4bdzIoCbK/119FGzVvMmLdp+8S1uD3AW
	fAMuGlVSAhALopbOqN3RJyQBpXq1Tkf+K9PHzQCQh8TKEBSX5r6FEux0Caqa0Y1LRH2e72
	bUwf8DaItR/Fu8MUUnnlXQYLsvSw/AUdGDlBPVsY2isCV/py2ajkGnIyBASy4DCIFqLvLC
	CrWbFJVHd0DQZsgMFZ3UziiwHQY+Pyv+tt9w+mP0h92ACoCsQPW3Zsqc/MZ8aS8zvX0b7y
	s1H2gVoZDowTjtYefoCJMZ49S0O4TnnHTk73XDuMKnbs4RKPZ6SORnvWZGp62g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=Qkzx5MnF+xyUXLAeXpy0ELiftBnLoDGWVBX0P69cYMlrIWfXRVtO0qf4UrZ0veBsQ6Mv3h
	8m9YjdS9YC0bXkBw==
Date: Fri, 04 Dec 2026 08:30:32 +0100
Subject: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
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
Message-Id: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2610;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=XEfc4F7KLKzRKhBCdfvKkyGNifLGyAsJ3Yp9Q/iFCps=;
 b=QFpeJa7YFwC+bJg/gPXnPi8K2ah7TBed7kyJBFKNoH1uf7Tn8X3X4N3N4YPHZseI4sfdmpVlR
 7G/IBBRqvsmAUpWClBr1QvPh7ZMFDPpe9+FF/3xLGcXHKrPld5CajQO
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 3 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
index 0d1a49529885..386eb3778934 100644
--- a/arch/powerpc/kernel/vdso/Makefile
+++ b/arch/powerpc/kernel/vdso/Makefile
@@ -11,19 +11,11 @@ obj-vdso64 = sigtramp64-64.o gettimeofday-64.o datapage-64.o cacheflush-64.o not
 obj-vdso32 += getrandom-32.o vgetrandom-chacha-32.o
 obj-vdso64 += getrandom-64.o vgetrandom-chacha-64.o
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday-32.o += -include $(c-gettimeofday-y)
 # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That used to be true
 # by accident when the VDSO was hand-written asm code, but may not be now that the VDSO is
 # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact on code
 # generation is minimal, it will just use r29 instead.
-  CFLAGS_vgettimeofday-64.o += -include $(c-gettimeofday-y) $(call cc-option, -ffixed-r30)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom-32.o += -include $(c-getrandom-y)
-  CFLAGS_vgetrandom-64.o += -include $(c-getrandom-y)
-endif
+CFLAGS_vgettimeofday-64.o += $(call cc-option, -ffixed-r30)
 
 # Build rules
 
diff --git a/arch/powerpc/kernel/vdso/vgetrandom.c b/arch/powerpc/kernel/vdso/vgetrandom.c
index cc79b960a541..e164e2052615 100644
--- a/arch/powerpc/kernel/vdso/vgetrandom.c
+++ b/arch/powerpc/kernel/vdso/vgetrandom.c
@@ -7,6 +7,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __c_kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state,
 			     size_t opaque_len)
 {
diff --git a/arch/powerpc/kernel/vdso/vgettimeofday.c b/arch/powerpc/kernel/vdso/vgettimeofday.c
index 4b712fb01a3f..11a69411e04a 100644
--- a/arch/powerpc/kernel/vdso/vgettimeofday.c
+++ b/arch/powerpc/kernel/vdso/vgettimeofday.c
@@ -5,6 +5,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef __powerpc64__
 int __c_kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts,
 			     const struct vdso_time_data *vd)

-- 
2.56.1

