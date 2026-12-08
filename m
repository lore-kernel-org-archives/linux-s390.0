Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701577;
	b=KqGHw4OGVltw3ktu9kt0oNIRt91TQCAOn/VOJQtU/cZlvHGzROwzbX00GtPAaGnxc4Wz
	 vadSkbN2eTJ6umLrWCGiI6eg3QODKV8qYzt4rvohDoGfsUdxApwB9K6bQbYDOUzsaECKD
	 8UcTCM1svCjk4NnqljjK0LjzVnDVVAWv+lh7egt+Rs4CAACBYLICFzLX1iRxOur/vVIWN
	 WiuSeQAY5do4r2ZAuQ6zayRBZaylOK4IuK7pCDRBuGAF3Ayawsj7d19gz5j8ZXan216gl
	 nGOHR8tFbKFuDBh+5CsOBd4ZXV6op7neh/0BT0Rxq4WL2jTRvNx4VPr2kdwopM2XuLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
	b=Ki3hnBIS0eyYl2BagFqHyNCbXCi8YrFuUhVxM5UuGhyiF/m84o5DUfLUJm5sx9AKTwye
	 ZpDmAUwy+ApY+skNmI8Lebh9vdSadX3SJPNjzzGcj+ZVa6ZeX6/9bcyhEO3zTy2rkbd4A
	 DtaOPOBlAxUQTEMh7SjjfNhdX/2Vfati09Q3VLjZ8eUxgzDOQdFeZukZLKN9JbyKatiRO
	 bAcLjHKtVHvTPtXo4WcNUYOQmzKqGe5ivWiqTYsuBZB9L1P1CZHmXmFHF/ADMXkqQrL+3
	 B5QzRb65diWicbLl5GiwIYyM5/R16FZ+i8tfBbvXeIQ92yRzL3qOn1awS6lQsyU71KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB1B606A333
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 03:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB1B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2338598f8f.3
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 19:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701575; x=1797306375; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=ZUgLuuoEi73lIcAred1mS4SzrWxWUJM72TdZA5lOl926Kjsy0VenSIrTa6UvJVysLT
         NpivbxgAW6+rDX/URWb4X+YPIyqR+qYZO0UnVFnAi4+j7aooHF4T1Yr5+0nrUrik/1Ig
         5LwUmsG88JenczX4txVc8lcxNxIYe9l32Aa5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701575; x=1797306375;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=Y3MT6My68AP8S5GBp0FXangv6HetnJPIbwWVT8H3kl+tytZdYtJam2t2VcqGCNR1nh
         EhId49PrSWhndSU4AhZWsOkw36pJG1DEZtsg7Kp/4HoQMZlEJQuiE48tJC6qmSIghtWr
         DUR9H9NI5rUOy4J+yRqzzXWWkKGx5ih+QNpjmV7IlZrzKFahjff0eDnhVwQULudnOqh5
         AVE2f0d/jkw5f0OlKDaMJx8uc9ODXWpBRircncA3Ile8Q42jmiUDRmkxAUzjP9YsyRyo
         nIMf7WptwC+vrCOckfoX/HI68lOjm+MkzBkW5w25MkldRJL4xEVe6GRzSIvbRBmCB//S
         2fJg==
X-Forwarded-Encrypted: i=1; AL+hErGKSzj6GPBy+SGBztt22vao39t6lailZgfTnPN8o2WYAq2FvJpWcjy2Av9+PhqVqnz4mirk+Ixa6xlv@vger.kernel.org
X-Gm-Message-State: AB4q+uEQCvyv72pBlE4ZuY2DQSBXoYzFQ+//LGI/fs/IIdzMBt6c8gWy
	FSN/G5JDZOJDWg9t/Y4TN7yJwwSOmOsWy94hd/gOrbF2XClpIhyWmZUFRy4C7SMJehU=
X-Gm-Gg: AZFdTZdTchLF/lIG6X4YUjCkdQ9fTa0S/duSklog83d2bOQ498hOaE9Ne20/oftHq6b
	Efe5LeFCP+6FDPS7iqpi1/h0rLsuvpC8POoWM5jYivfB7sovMgc5yNf/gANXxWR4mQYKBjjijz5
	MzsPAj0NKCXmUioylSKx8y4gs6vQeiD21Rr0SmpRmIczD5tNQMEIqJYtqH5XtXCjVvD0Z3koDWm
	3RdwF+LFmux5K83DT62vyNNUboj6rBxCBXoWectobDwGwL2TI1plXZSgmOFQ5+RDs56as8XMTDe
	WOFIW1SpeGLWhzomfIME8vPj076OqY5aR49U7GfK5UqYei2zBoNdvNYZn1N8tOythM/42QGM6EK
	M3R7CYNVDq1NpgfcrcRZNDJPzhGEvAReB7G5FaILsjdj/kOvAAFKF0x4xAvLmGm8SMISfoyqdCf
	qliI+7g68yGArmVF9atQ+79ZEurMKA30Z4u8aa4UoxOUdYolDktSK2qmqjXyxK9QcYRGrFoL12c
	l23AjO1WSOfd7gXpn3riFcnom+dCaUENRK926Wt4hizwrDAbAZ+J7ddVMwjsWjZxAkg4Sl17FMf
	DATmYu4qSuRQmpRifQj3QBENWBDebXQJknTt4hhsu+BMiXvaVohpOqPxYfGUSfS0tmIMuf9XNUK
	utXxbtfOh5XQCV3nhan/Bg5mUEv7xrZafmsWuZxeMENh/XnRhIkryv5rlgqiExn0HxsChyJx2mC
	WnwlqrLSP+Fz45GDtt4/KJKnuzAYG3WFjhH7fjkeT+QAToZTWX/QSvuqkzVNTW
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr24127695f8f.9.1796701575279;
        Mon, 07 Dec 2026 19:46:15 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm4900297f8f.37.2026.12.07.19.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:13 -0800 (PST)
Date: Mon, 07 Dec 2026 19:46:02 -0800
Message-ID: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..3d01876de9d9 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index f519d13e119b..82245fbdf250 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

