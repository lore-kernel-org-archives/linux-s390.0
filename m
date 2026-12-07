Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677570;
	b=QPeVmjSfy9QalHii8I7uXldnikq4UBhn1Z2UWrAELVUF/0U10iq/6l4pI8HYgTP2byVY
	 w0xNZzdNEYGP7iXJr32aWZwekdKeN2pVqjjtVfENjBQX07F3cF9nnKxIOQfbbCjYtN+C9
	 2xNasUomX4tKvNV8pTbZukhMEnWd7mPw5tWUFExGyLEsqJ7yo5XZ5DIZoz1JCBhM9+BJW
	 Yt5YTAm/y+p4vt+ajIVBpayuCAwFU8RfRLx2o6BoLHsXtvODP4rZWqCP9sYvlpgf7uiFT
	 KNiNTm7DAToL4IM9/Ja0J3PMpC5z0tLA4rQQ0/rP27h5asfm/nvThLiiMAmBZnK+7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
	b=Ok+UFFRDZreY2Lqo7EZBaVXzfOTBBd20dZiT7weE+b8ejhxhZMa0GIJ5YJD+XnvqeM36
	 EKGqeyYD4LcV2JddL8TesGo1JuS7AV/H3eHp83VJ+HjVz1zCNBbUUPItpAg19Igd1J7cf
	 P458xouoOxz0tUyOWU+8vozk2JMj190qHue1P9gMI+paj8qOeHkamNV858AcXYWTFABvM
	 HvbfRzUh7PxKqnYhaIeI1Ame+E9RwTzT8zgeCLSCYSksHjxVnSfpceYWrk/JeVcZ370YV
	 84vIBJS2kj3mt1XjONDelabtiMKSpOVbdJyXsXQWPwd/lQC27NyBf5XmscfqSrjkk5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZzB1DiT;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB005606A32F
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 21:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB005606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZzB1DiT
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123971d1bso35511916d6.1
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 13:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677569; x=1797282369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=LZzB1DiTsjl5jzPcnr8DK25PNagtdcSImnbpvBG8KfvxHyCCUWIBX2hjo1OCtGNWbY
         4qEayT8iti9Px8bJUe6uZA/L72DHGdZ3RHvFXPNhR++gO+MNxhfVEkOOUA0VoQmFn2Yc
         TfTYllkpy4cRDkl8Q29m54bdEMLln+cCKAfT2qtQOrNGg11nFbgBueXnEK2BSJnBbM8x
         W2paXb3gb6XH3O21J1jjj7SkTnRCFo2fQM3Grx82uSjIfYkZXwQUFJRPNSBdKSyspWm3
         IWVyQnrTwKvK5xeVhGWWcexAKekVVFRMbj2yA9tt8d0sUIkX8osYX2leK3QzVcr95ehy
         RbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677569; x=1797282369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=Z5rH4apsi6o1nbR+t4V7He6BQ2cyB+h2Ofw+v6WlysWyBFb9HHdGR3zkOAAD/CUfUs
         9ivOZS9bjv13ZrgsBjlCFMeXm8D3at3rp1C8jsRHWcpsPnh+VYQf8crIRwIuVTwxRBh7
         vb7cAowqea2zfqsu1FyN9nn63PnX4aTXiof/6s+W4g3TpxHLOPAnhL5d+uPAyR4FMPoq
         7VN8R/Be6TxNI+PJWySk99DdLPH+d/lMvQbzIsx8jcvjVVFXLeAaEyl9FGXr3s9tuPFt
         hXUwsBVJMwrahshAdXYoQdM6AVgljX54A6nr8roiyPgm+YcnSuiWN+Poqw53h/grQaFd
         Z2ng==
X-Forwarded-Encrypted: i=1; AL+hErFY4eYf4/xWXMZaKM5yAvBWsvl0tNIMqdWtvwSW3A0fLbYC3ollQr5aYogcNjh+9rwAtewipWeBR3WY@vger.kernel.org
X-Gm-Message-State: AB4q+uFNs549wZHGepMuWXtedsx+Ln7O9uTrOlUBlS6l4NFAdVJgE3cs
	mMV16X/r9MVuYWpGj5yUyoDJVmMr37feJdSMEtI7HjGArCgd+5EKiRPQ
X-Gm-Gg: AZFdTZdgsgo3pcxZ3GQQYh5UN6m+tj48R+rCTDoXR3oqiVLO4sWfmkiqO45/4SBEAtv
	psL6881GnJfFTkrGM8qCNpI2aSqtIwWCY/e+uObb1s4pM73IfM6rOPrrFvRGbwYTA+j3eY9IGex
	mzIYX6AhTT/D8fJnJGTV/RKtyj6YrT1v4a1REYHWCUAtillgkdgdyM7XJ1594wDtFu1GVtSBGTB
	oNbnHTm7ymh3+8sjamQizbG4E/LTCVXBvYJrnPjJmdPK9uUpNQEph02cbq87Tza5uCwEN4u5RAT
	G7h5IEvtX/hZLBwD0Gj3pC6Zf21j58ZqCWDAdRhCLUQxl1rD9Sd3DFvDIkYOcKEby14q6KuuVqm
	+X1iLaYemlnMOVjVhpRDWjXKJ5dveX6az2CFWodPIbMoM1yZ8z3dDLiu2C4+L3dC8MnG6FboxjZ
	JdDHU8UdGsoN1lvQ/dbG4l2iQEKIAoA1lqQR6q7Vtq72vSBjK1JIWdUBXx8DAK7CFUmnjF29aaX
	1FS2bs92drQRIwo/MmlyQ0Nq8DxNJqhus1Ta+kiflLjN+8rChrIM/M5whya3TLimklwciHgy1uP
	rVPgbTROwxSrFRMUcV7u+ps/3v5fYB9J/kVyeno0ljlN7ePdEIS7v8hdQuBkXH+3UWr16M7kYIj
	obgKAsaZyViX/StYkpLI056z7x47NeKTB/bGuYg==
X-Received: by 2002:a05:6214:c4c:b0:921:d7e3:afe2 with SMTP id 6a1803df08f44-921e23b0760mr179143376d6.8.1796677568499;
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 2/3] rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
Date: Mon,  7 Dec 2026 13:05:33 -0800
Message-Id: <20261207210534.47295-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the rethook node, and it replaces
the return address with arch_rethook_trampoline.

Move the second step into a new function, arch_rethook_set_return(), on
the five architectures that have rethook, and let it store the
trampoline address with WRITE_ONCE().  rethook_hook() calls the two
functions one after the other, so nothing changes yet.  The next patch
links the node between the two calls.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  1 +
 7 files changed, 35 insertions(+), 10 deletions(-)

diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..0ccb4b7c76d7 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,6 +197,7 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	arch_rethook_set_return(regs, mcount);
 	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
-- 
2.39.3 (Apple Git-146)

