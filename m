Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873266;
	b=RupF6r1ayG9u2H6cFKnILF/KS/Te7OZ3wCT/TTd0JVVQrc283anJzYuy+9h06LPy4s5m
	 YIym/lbNFXBzvqs//4hdBV+dC/WtyH0ds4BXzoCRttYoGKu1TPQJmdt5wgzg2et9U2qXC
	 FcQ3/4fMz/CnaqbLYmAG9Nn3p5jaf8X8pPS2BwTkqO9T3ZVYwvYFxY9XMKQ5CLq9/wzbl
	 ZRlpKEEu2ttI5WrYBB6hUlmL9G5DQ4pAZmUfvAAPzcipEBLYUH/bq29u3aOue74VrQyJI
	 VNcFIIX4RKZHeGz6xMbXYuY5aV5Fx5BShk0gqyVDsnN0ON2ZPYb4zhFhUMHV14pmMSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vkGSK78I0hI6MPxgmiNAgEw6tCYZWx3GD2FJj9CSb2k=;
	b=S9JaqTqxTPFA77yVjKOuarfxJYN51Q7Yd3pgldHvsrrQnIMNIGy/CdffY63ndP2ZXy4A
	 lQDEPRKXPfp5AQ3/BGcM1qtW2MrJBc+dlwg2fFL89NviTW2Utxb4RStJvrVCWijamLobU
	 r5CHHk0dp6E4+0XGVEQkt/DoD1QQ4jcKCIfbJnaKkCxI8wAflth1ZgB93a+CGgp6tcprl
	 ctoEmNBtXVxyMgcZtagzW/uQtN75a0DCmqSAJHlxJx4Z5THOmkvZ3Qb9zkhUrx1bu1wzP
	 mjbf25t4sMEg9qPEnTEv1JiwCHQLYAQY2w1GhmlXf0pNNry+k4lV4VsBL4IzyNczwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf6oB+Mc;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E54606A31F
	for <linux-s390@vger.kernel.org>; Sat,  2 Jan 2027 07:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf6oB+Mc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd7870927so5606955b3a.1
        for <linux-s390@vger.kernel.org>; Fri, 01 Jan 2027 23:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873265; x=1799478065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vkGSK78I0hI6MPxgmiNAgEw6tCYZWx3GD2FJj9CSb2k=;
        b=uf6oB+McOqdEpbjQQx0v4Pqc3TxGxzXBCa0oU/JpL1iF6PgCplSmvUdLyPPn+NPZSt
         WMpCGP2QPGqeaIae/aIDThi+X/t9qB7AcOMFwV/d/jR12LTdzPuRNOjeuYxYtR6CGHes
         tIFCQDq6mAdG68FT5Z0jZ0PzhYgVpJLeL/vPl98P3HzVOHD5LoiyUm+XL0xT8Ms8h76U
         IHH94SuTcZNYuLRIoRr7qnFUZIv1dGSBtVzAhVs7gBxz1Dwwbc8egc7UGSRKUAJXRmet
         SjT5OYZBS7rUifp102nqx+1Z9aDlJasHdOSPlGvZajoG4ClNujX1L0xeP/XFyb6rP4Ef
         F4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873265; x=1799478065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkGSK78I0hI6MPxgmiNAgEw6tCYZWx3GD2FJj9CSb2k=;
        b=1Qp7nSDyLMWzN8u8XdCtBJ1BOVFxDx4XT8LpZtPgRqY+xXqZWI3/2YULb0xlQoQska
         6lCKYjPTvdp5ocIwfU9KY+PnZKVOrtjgcjfNMDLjtjrpvmRtx/vkTGLUoWHpeCnutFJA
         1zhXRizbovbSG19TCdDA4vxEn6TZ4x40Aa5t3y8OzOJ6+gW1+NnJv3+ZunquLqCyCgnX
         JMtq7MXEgNhwmr7a/3UxAB3BHATUSPZi7Y+A7lhqwBCz3S+mwrp93PUQtWUkkr1Ni427
         AWsxDIg5hIYtJinOwBIRP2wxnWSPNWK854q6GP4mwVIithn/PLfJUoDBBh4kCh+uFlV3
         5UOw==
X-Forwarded-Encrypted: i=1; AL+hErGA9btpgWANwH00Kpegj7tigRZFbn6MHnRsJGAcnprrJNaxvYrGtrtFMmWQ5dJ3q0EAGTOL9N3gy5c6@vger.kernel.org
X-Gm-Message-State: AB4q+uE7FZtonj21RfX9qIjoLyJ13On0hCc5jhOWLs6Vlk+9yhFYueuh
	qg1ibdk2/75fflCuaMF9WOaCMslD9XIGrDjbYCDMMbwdnuf3N7EvUMeE
X-Gm-Gg: AZFdTZf/5ME5u/QtgFXkV5jUYdkaCvu/ELQX7QWhSx27YUjMi2/UIu4WhFUlVtoGhkc
	43YHXOxJvEP+SZaLfN3ijyO/Fa4Krp7/qrf62yaGpCCGOiv8VbCTI3Qj0IZV+t9MrWa1tmDM5FH
	JHC5+MmJOLTwiqsmoZhhiGi8pMMTeijLhpKeDzeIiDAJDN00uaY23QiFVVhH8kMbeMAGnMgg3d4
	wkWGeJGOpbLXL3uSPOfk4ACEsmRhbw/5oNCsFYR2Fh6e1qbnu615u4hQLa7NQUpaPYg6oXWQUM7
	WGu+0GJas+Q32tlvitsd/GlGFhERlVgQBJ2KHXxDfDKvACUtkKYtlJ8s71iNTYhpzHUWCZ9KV5c
	8rhHyeoLqACUKfHh3QGzDdkUr5TVwyqmO3M69hxPtXCqhuv6+fS+ubxqvE2lx5HOMigkna1ZGWM
	1XwuHNY9CCxbbFjKXv7h7qxgqVxheMjRu/4AhrIHsMv6rQWVQE9DK5c7HXRkrluDif3Gdj7Q7zW
	flE+/n7w2p73l2tONkL6LV5LgRMNA9Zkk4sZvYd+HC2fDdcipk16wr0Psr3fWLkI9QRYAHhpoGH
	HgJcnbkKmcO7fdKVe6hV8wipiKaD42VNcsGaXzrw2/kYLZtN/xzVUODPefBy
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8f274da3718mr26757940b3a.17.1798873261262;
        Fri, 01 Jan 2027 23:01:01 -0800 (PST)
Received: from openbsd-7-1.localdomain ([159.196.181.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm29080622b3a.5.2027.01.01.23.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:01:00 -0800 (PST)
From: Brendan Coles <bcoles@gmail.com>
To: hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com
Cc: borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	linux-s390@vger.kernel.org,
	Brendan Coles <bcoles@gmail.com>
Subject: [PATCH] s390/boot: Allow KASLR without CPACF KMC-PRNG
Date: Sat,  2 Jan 2027 18:00:44 +1100
Message-ID: <20270102070044.22092-1-bcoles@gmail.com>
X-Mailer: git-send-email 2.53.0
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

check_prng() disables KASLR unless the CPU offers the CPACF KMC-PRNG
function. Only the fallback mode, PRNG_MODE_TDES, needs that function. The
preferred modes, PRNG_MODE_TRNG and PRNG_MODE_SHA512, use PRNO functions
instead.

A machine with PRNO-TRNG but without KMC-PRNG therefore boots without
KASLR, although the preferred source of randomness is available.
get_random() fails for all of its callers, so the virtual address of the
kernel image, its physical address and the address of .amode31 fall back
to fixed values. Every boot prints the same addresses:

  startup: 3 level paging       0x0000040000000000 vmax
  KASLR disabled: CPU has no PRNG
  startup: Randomization range: 0x0000010180402000-0x0000040000000000
  startup: kernel image:        0x000003fffe150000-0x000003ffffffe000 (kaslr)
  startup: __kaslr_offset:      0x000003fffe150000

QEMU guests under TCG are such machines by default. TCG has implemented
PRNO-TRNG since QEMU 7.2, but it does not implement KMC-PRNG.

No real machine with PRNO but without KMC-PRNG is known. Guests under
LPAR, z/VM or KVM use the CPACF functions of the machine they run on, so
this change is not expected to affect production systems.

The benefit is for testing. Developers and CI systems without access to a
mainframe run s390 kernels under TCG. KUnit and the nolibc selftests
support this, and Documentation/bpf/s390.rst describes how to do it.

KASLR is enabled by default, so real machines boot the kernel at random
addresses. TCG guests never do, so bugs that depend on the random offset
can stay hidden there. An example is the one fixed by commit d7fd2941ae9a
("s390/boot: Avoid possible physmem_info segment corruption"), where a
memory reservation did not account for the low 20 bits of the KASLR base.
A TCG guest only ever tests one value of those bits per kernel build.

Check for the function that each mode needs, in the existing order of
preference, and disable KASLR only if none of them is available.

The selected mode does not change on a CPU with KMC-PRNG. Checking for
PRNO first is safe on older machines, because cpacf_query_func() tests
facility 57 before it executes the PRNO instruction.

Fixes: b2d24b97b2a9 ("s390/kernel: add support for kernel address space layout randomization (KASLR)")
Signed-off-by: Brendan Coles <bcoles@gmail.com>
---
Found while testing KASLR tooling in QEMU guests: the s390 kernel was at
the same address on every boot.

Tested on commit a79543c10b20 (7.5 merge window) with the s390 defconfig,
debug info disabled, built with gcc 15.2.0. Booted with QEMU 10.0.50
(v10.0.0-529-g5134cf9b5d) under TCG on an x86-64 host:

  qemu-system-s390x -M s390-ccw-virtio -m 1G -nographic -no-reboot \
    -kernel arch/s390/boot/bzImage -initrd initramfs.cpio \
    -append "earlyprintk bootdebug ignore_loglevel panic=-1"

The init program in the initramfs queries CPACF, prints the kernel's
addresses and powers off. It reports the same functions for both kernels:

  CPACF KMC-PRNG:         no
  CPACF PRNO-SHA512-DRNG: no
  CPACF PRNO-TRNG:        yes

Five boots of each kernel. "virtual" is _text from /proc/kallsyms,
"physical" is the start of "Kernel code" in /proc/iomem:

        before                       after
  boot  virtual           physical   virtual           physical
  1     000003fffe250000  00e50000   000003ec47d54000  32854000
  2     000003fffe250000  00e50000   000002717d1d8000  365d8000
  3     000003fffe250000  00e50000   000002d6e5540000  33540000
  4     000003fffe250000  00e50000   0000036baf7c8000  331c8000
  5     000003fffe250000  00e50000   0000017fca314000  08114000

In these boots, the unpatched kernel always prints "KASLR disabled: CPU has
no PRNG" three times, once for each get_random() call. The patched kernel
never prints it. Its first boot:

  startup: 3 level paging       0x0000040000000000 vmax
  startup: Randomization range: 0x0000010180402000-0x0000040000000000
  startup: kernel image:        0x000003ec47c54000-0x000003ec49b02000 (kaslr)
  startup: __kaslr_offset:      0x000003ec47c54000

Other cases checked:

 - CPU without any of the three functions (-cpu qemu,prno-trng=off): the
   patched kernel still prints the warning and uses the fixed addresses.
 - Booted with "nokaslr": the patched kernel uses the fixed nokaslr address.
 - CPU with both KMC-PRNG and PRNO-TRNG, using a QEMU modified to advertise
   KMC-PRNG: both kernels use random addresses.
 - CPU with KMC-PRNG only, using the same modified QEMU: both kernels select
   PRNG_MODE_TDES. QEMU then aborts, because it does not implement the
   function, so the TDES code itself was not tested.

Not tested: real hardware, and PRNG_MODE_SHA512, which QEMU does not offer.

Current QEMU master (11.2.50) implements more CPACF functions, including
AES for KMC, but still not KMC-PRNG.

An AI assistant (Claude) was used to analyse the problem, to write the
patch, this text and the test program, and to run the tests.

 arch/s390/boot/kaslr.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/s390/boot/kaslr.c b/arch/s390/boot/kaslr.c
index f2de79a69031..b383cbe60315 100644
--- a/arch/s390/boot/kaslr.c
+++ b/arch/s390/boot/kaslr.c
@@ -31,16 +31,14 @@ struct prng_parm {
 
 static int check_prng(void)
 {
-	if (!cpacf_query_func(CPACF_KMC, CPACF_KMC_PRNG)) {
-		boot_warn("KASLR disabled: CPU has no PRNG\n");
-		return 0;
-	}
 	if (cpacf_query_func(CPACF_PRNO, CPACF_PRNO_TRNG))
 		return PRNG_MODE_TRNG;
 	if (cpacf_query_func(CPACF_PRNO, CPACF_PRNO_SHA512_DRNG_GEN))
 		return PRNG_MODE_SHA512;
-	else
+	if (cpacf_query_func(CPACF_KMC, CPACF_KMC_PRNG))
 		return PRNG_MODE_TDES;
+	boot_warn("KASLR disabled: CPU has no PRNG\n");
+	return 0;
 }
 
 int get_random(unsigned long limit, unsigned long *value)
-- 
2.53.0

