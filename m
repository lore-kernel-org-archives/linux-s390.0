Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983730;
	b=clrOQb1t1Vc8mUMQtXyphuW56bX+9KjNdaaT24RtmbMvEMT0EOwPXKqOTq73JtWC96Tj
	 Xhha9pjm4tkR39+gxOItm0jUVzKz+MiPn+6qHuaotwcRJ6zt0uMnBaSaNCAhZ5gRtoN+v
	 8ax5pwlLcN6Nx9xCVXUEQE2tJBnMQ9ni2Nn8LXikixc5SA/e41GThs7tSpYMCzVZj2Xxq
	 MMY5HCxnsJZ4ee2b74eXA5a/glzAW5mwqg0rUzOEjo2f0NxVaL999Q7AIBQAq0Y03dI/h
	 1ueJJZV7J5BcKbAOdrA/s3wTgGJmoCY39GS+foV7V4AXtnocrDdSPltRwitrP23VwFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
	b=HRvNKmikr/q+sX7e5IMveuU9+2TPx2xCaFCm1GhDtKwHxOmSJ1xsY35R1P/6o5As2LUU
	 uSP+LOLKIPHQR/V0BSO/oTqMUTjGcCVXKjf6CzA9EAHVg2uN/ql37svIfr893R3Cn82sL
	 TaIhiSfgeAUvMEDXKYpe1iKsSpNaz570SVl2Ahti8Z0II+SzHENztUp3hSSNG43fftOUb
	 KY0FrQsBu/5AmIyV8PXjJuSe1Yj/qPMVX+g2yc1s4GgV3bfHMW1tV22ppF+JigcJRSYLa
	 xAuEULbbeI4YgLWgBPpR7Joe4uWRPAWBkwoP6N+SHJOlCHwZJabvDbqb5lMUkJgiPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqvAD+Ci;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197F9606A338
	for <linux-s390@vger.kernel.org>; Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqvAD+Ci
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so8961251eec.0
        for <linux-s390@vger.kernel.org>; Sun, 29 Nov 2026 12:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983729; x=1796588529; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=TqvAD+CiLXeG8zgJUVaejdR9Bs2pAi9Uddw68Hxj9Oxl50Fhkn3jdnA/ZZkm68LUwq
         Dp0itGCwAXlkbFCW9i8a1LRje8atjbK23CSm1NUXnBtiXJ5olv/sNhg4LBMvKL5TCVBB
         5J0XzBUSs5lSdlgPV4DHrWKz4G8IyB00oSGPe7fCPHAACSfE82dcT5izR5OKC9dhLDEd
         jUryluhFXYVjkqL1PJfO+iICyeu4rTcWQfwUX3nRWx7gOmb+1bZd/yRql0vHXYa0Q0aM
         QcRyfKsBf05hN0mmwBK7rk1n/P29vyP07weGJm7HfPNVPMT+4UJk65FZzr8Ppb/KkbTc
         jEgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983729; x=1796588529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=g4gyp/SgpdS4BCan0tl9pddEIT4DfcXwFGaSeaEDl3S7Tk2RyjBVeyShk1deYg+H8W
         PvInglOk2A6JFzWQVon5VWSj701Ng2gHJmzrsPBRHalz+uSH/yIQL/6rf4ZoG95PTRFq
         v02kCxWe4hPWgOv7dNDWajXGAoR9edQiTwj/iIDSb4yyXYVhuNrrz2qWESb5+152P6hq
         FSump2CCvdoJvGc1/uP+Z+w44VCsZ3EN9VfdMWfMV3GhibFXdSEpsPwBT90JJ75c4luC
         ogOkxwIka3NdDaeZZwW2ztWJOo/u+JvXbuKoY6N83Fqu3qsDAx28FkeByaFcWSxN/Mn+
         7HGQ==
X-Forwarded-Encrypted: i=1; AL+hErHBzcK49UDINnfTFZrzxi93ep7xJz9aOJuL4u5EYj7TrD9CZTjSMVkuWFJ/NbyoM/M/xhsHdCKC/woj@vger.kernel.org
X-Gm-Message-State: APuU4Z9YICpmExFPOJQHbLYyPmpwf7ZTY4CDeMHV7D6uas6kpAp2GXAe
	UCqbPzTMe7HWOJFYYC0B0APmFYlURGjRAUKSIBVuB+ve82xgt/CChrd7UCMORIGhIKEmx4SEc4P
	lhuYl1g==
X-Received: from dyrp21.prod.google.com ([2002:a05:693c:69d5:b0:36a:e67:fbc2])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c3aa:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-385c28baffbmr32205191eec.17.1795983728731; Sun, 29
 Nov 2026 12:22:08 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:02 -0800
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-2-surenb@google.com>
Subject: [RFC PATCH 1/2] mm: introduce should_retry_mm_fault() helper
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, willy@infradead.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com, 
	baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, 
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
	usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev, 
	osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org, 
	peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org, Suren Baghdasaryan <surenb@google.com>
Content-Type: text/plain; charset="UTF-8"

Page fault handlers test VM_FAULT_RETRY in the result of handle_mm_fault()
to decide whether the fault has to be retried.  For a fault that was
handled under the per-VMA lock, this means falling back to handling it
under mmap_lock.

Introduce should_retry_mm_fault() and use it for these checks in the
per-VMA lock path of the architecture fault handlers, in
fault_signal_pending() and in mm_account_fault().  This keeps the set of
fault codes that request a retry in one place, in preparation for
splitting VM_FAULT_RETRY into separate codes.

The checks done after handling the fault under mmap_lock are left
unchanged.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 arch/arm/mm/fault.c          |  4 ++--
 arch/arm64/mm/fault.c        |  4 ++--
 arch/loongarch/mm/fault.c    |  4 ++--
 arch/powerpc/mm/fault.c      |  4 ++--
 arch/riscv/mm/fault.c        |  4 ++--
 arch/s390/mm/fault.c         |  4 ++--
 arch/x86/mm/fault.c          |  4 ++--
 include/linux/mm_types.h     | 12 ++++++++++++
 include/linux/sched/signal.h |  2 +-
 mm/memory.c                  |  2 +-
 10 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..48e2aa4dbb63 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -407,10 +407,10 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		goto bad_area;
 	}
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..41165beccab0 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -718,10 +718,10 @@ static int __kprobes do_page_fault(unsigned long far, unsigned long esr,
 	}
 
 	fault = handle_mm_fault(vma, addr, mm_flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..edbf700af18e 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -247,10 +247,10 @@ static void __kprobes __do_page_fault(struct pt_regs *regs,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..eaadb8023eb2 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -503,10 +503,10 @@ static int ___do_page_fault(struct pt_regs *regs, unsigned long address,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..742b2cc3b495 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -360,10 +360,10 @@ void handle_page_fault(struct pt_regs *regs)
 	}
 
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..3056b33496ec 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -303,9 +303,9 @@ static void do_exception(struct pt_regs *regs, int access)
 		return handle_fault_error_nolock(regs, SEGV_ACCERR);
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..23edca8f0555 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -1341,10 +1341,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 		return;
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce42..7a80c904eab9 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1739,6 +1739,18 @@ enum vm_fault_reason {
 			VM_FAULT_SIGSEGV | VM_FAULT_HWPOISON |	\
 			VM_FAULT_HWPOISON_LARGE | VM_FAULT_FALLBACK)
 
+/**
+ * should_retry_mm_fault - Check whether a page fault has to be retried.
+ * @fault: The fault result returned by handle_mm_fault().
+ *
+ * Return: true if the fault was not handled and the caller has to retry it,
+ * false otherwise.
+ */
+static inline bool should_retry_mm_fault(vm_fault_t fault)
+{
+	return !!(fault & VM_FAULT_RETRY);
+}
+
 #define VM_FAULT_RESULT_TRACE						\
 	{ (__force u32)VM_FAULT_OOM,                 "OOM" },		\
 	{ (__force u32)VM_FAULT_SIGBUS,              "SIGBUS" },	\
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..9e1334379296 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -448,7 +448,7 @@ static inline int signal_pending_state(unsigned int state, struct task_struct *p
 static inline bool fault_signal_pending(vm_fault_t fault_flags,
 					struct pt_regs *regs)
 {
-	return unlikely((fault_flags & VM_FAULT_RETRY) &&
+	return unlikely(should_retry_mm_fault(fault_flags) &&
 			(fatal_signal_pending(current) ||
 			 (user_mode(regs) && signal_pending(current))));
 }
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..e0f1aeed713c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6876,7 +6876,7 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	bool major;
 
 	/* Incomplete faults will be accounted upon completion. */
-	if (ret & VM_FAULT_RETRY)
+	if (should_retry_mm_fault(ret))
 		return;
 
 	/*
-- 
2.56.1.839.g22a8290db9-goog

