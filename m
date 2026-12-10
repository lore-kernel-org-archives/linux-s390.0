Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862781;
	b=EZOVlrzCw/RhFJ7heY0sXlm2JJp0HYL4RucF3HEnWEwZPfe95xBSLOlaN1UwuRgtDX7G
	 /UEW9fe5csVp5xr0KisaCEB6ONASS7dalQESa7n+Kbb8jJvwpQcKMX0ePFS5nMMtWPctY
	 8kTmneGDrgtb4FxMR2DEJlCaiQi38qqW45WsY53YJwaxeLjxwNMe2clM18YS8TwS588wh
	 44qF6kQ/f+zKzlPldPvV1W6rgZzDo3a+4YI93ObXQH6oOttVqj5AkksnSz5VwcREsoAKm
	 Qu1/I623ApzSawU0FS4BRbhX7kS+YyO80H7xyRRqGe91FYTc5tQXCoftlIQEu7hrl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
	b=giF7ZOqTRoe1hQt7JaGyOVMwccUBUBzEVr9mOlF9jPJhTMOzbIf+bP5LEf48QKPH+OEX
	 uleamv53XyA9uQLtwOIL7plf0nHmdiEmFHotVRT3FYUxvD5AHAt8yoIYG8pM7bW1+dEbE
	 CLwrHfv+kgw3YryJMBWBU5NlhnAZ6CD8EYQsv0iaN3nmj/dnTvRrx7gs6HjA68QDU0t7W
	 7DvU5WjLF4kSZNHRXl9Fu2Knc1dL/i6/rvAfYp1IGoQzokxkBg2yma8rN+RivgPrUW4ez
	 p4xD5rmPwBw2c0sFB92uIVKyY/5BxEwbarUbjDr1mNDyXSBu8N/zs9FuqB0sK8642dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lgfAhO+0;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF45606A6A5
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 00:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF45606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lgfAhO+0
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5c0d8a835so18216687b3.2
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862780; x=1797467580; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
        b=lgfAhO+0YHCw5QE7T9b+EVqxFxZKK4J/AY63GtbGJWST1Yp7tm6oDqWVfpPv6uRLba
         6earWq4J5fbxrV6XKbrKHrwsPNZzX7E7h6tQwZ+BWdAVZ8H5eErU9MZeMHe6HEm5kQ9f
         /U3JmrjWc9sVgM1O8gPHxwcT+O+CocvoKYtDo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862780; x=1797467580;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NjPNRx7XIg7YbH7Qt7rbaESD/o1PdtVyodUccB6GHU=;
        b=xNYs7ynuXQaUG8uSpSHAocoS4W4Nj+z3AP2IoPSu4I8IFgn3SBLsuBWL70FpN70sVP
         qyJB8Q6qQywvYkmrx4mR/JRHlZUMl7RVnszX1e7wbS24JKBp9JDx5XEihVFL090HQeoZ
         i+UFIxGbj4LujcXhLUjdO4k6yqHBPzCdFJsm4GZS/oF0ZsLG6DMJrtckdV28LoN2B4Gz
         Mh6Lus0zW/uxQW7THRdvukV5/T5QVCrUIMDOOnUWypnm0r+rdBvEclr09zG32Y+IXFoL
         KEpl930RP20UsvkLN4khkZW2+1w42nw7Gu5EbZ+yihDstchaviFwvY9rfHTcm5GB5z3p
         qVag==
X-Forwarded-Encrypted: i=1; AL+hErGKfbYuLdM+Kfjcbw7LiQABlmnquQUJ26qXKC0B74onpTckgobkHFQ7YMRdq4iSp+v6VBESSP/E42Qk@vger.kernel.org
X-Gm-Message-State: APuU4Z8mNsayGz9D3L7ey0d/9j7i74gIRC/VGUJ607JhhdBAAZ1BJHdz
	Ttzzp1uq3jrilMaA7HAm5jbXQqmx/6IAYciCSBvt4Gu82jccBgqFIgqhwBtlbmv1do4=
X-Gm-Gg: AZFdTZfWpt1AmMgcWSqOug/V18+IwCdjTe0fxIkrrW/XI2deXiIlafPPjnROjYmhDTu
	ObLgIGrjqO7cgZR6QX+3TvloAncYW7Qko350krBZdEJc6ERSkjV4x0KMRaEi6Wj2bB2d0dBaCVp
	5qxLlUC9TpJlP1kRMMcBJSfaIJfzSuQJg+CMvoVa/p+M5h5jBEkZhKXg9gZmw53P8tyloayzJ/O
	XsQoz3mGTJb3agXCLJQNrbS7+MPMVXA8rn892OPPKw1I5t3PgrAOYdNj+l62tt4AzrNi3In40BG
	BA8zCSsUMR7VrFksP6CRcVmXQPZpxyX98WDCPam3MWftTP1Ms5rUMbMBswCl0PXYNkpIH1f/Q9t
	ynjwEQ1KX3M8ywQklJhcioQUDoAUBjy5GJYaJElJ0xqxSWwbJg0W0NjxNRtQ1gwWJIUBwzhj5af
	x+jgDMw/KPkqvWAjrsB0mMnZpCEffZunEstmIrcdRZE7XSyEGb9QWVnrW1kf48SDI8fAMY12cJg
	SMxpAZyhJJ/HucMjY4/z31ILaq2S3Crm3pQNNTmGgZtIwBhzJ1LXI8wYs0LrpWmEaYqzxr7bqmJ
	1g5kxvlnLOKEe1c+dFjiWordGmFkMhHTwFuT/ryKHHtkonMlr3JRAKPuwKp68eLtpdfTP7HnJR1
	BwNW2/AqRXbWKNtzn1sWW3UXwXUOIF/x1wSM2sERqNFV2wwowgZJ1BOQAxbgEDkAc1fieD5RfBc
	crkmSAqhgXq1KEwSGEIO0ownktW6lrwce84rcnsvGF4SgNz68M5VxJSjp3oC16ZPaX+1DKv/dLG
	azDdciITTeDkGdF9bkRzbeQBZSLLSz5BICUORa+
X-Received: by 2002:a05:690c:ec3:b0:8b3:33cf:1fdf with SMTP id 00721157ae682-8b7359e5589mr28250257b3.14.1796862779898;
        Wed, 09 Dec 2026 16:32:59 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681f308sm17151857b3.45.2026.12.09.16.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:59 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:57 -0500
Message-ID: <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/4] mm/mseal: remove VM_SEALED_SYSMAP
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

__install_special_mapping() now seals system mappings itself, so
passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
anything. Let's remove it from the callers, and remove its definition.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/arm64/kernel/vdso.c     | 9 +++------
 arch/loongarch/kernel/vdso.c | 3 +--
 arch/riscv/kernel/vdso.c     | 2 +-
 arch/s390/kernel/vdso.c      | 2 +-
 arch/x86/entry/vdso/vma.c    | 5 ++---
 include/linux/mm.h           | 6 ------
 kernel/events/uprobes.c      | 2 +-
 lib/vdso/datastore.c         | 2 +-
 8 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..542adc47cd02 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
 	mm->context.vdso = (void *)vdso_base;
 	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
 				       VM_READ|VM_EXEC|gp_flags|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       vdso_info[abi].cm);
 	if (IS_ERR(ret))
 		goto up_fail;
@@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
 
 	return PTR_ERR_OR_ZERO(ret);
@@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
 				       VM_READ | VM_EXEC | VM_MAYREAD |
-				       VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYWRITE | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
 	if (IS_ERR(ret))
 		goto out;
diff --git a/arch/loongarch/kernel/vdso.c b/arch/loongarch/kernel/vdso.c
index 1edc8fb720de..c9ffc124bfb1 100644
--- a/arch/loongarch/kernel/vdso.c
+++ b/arch/loongarch/kernel/vdso.c
@@ -109,8 +109,7 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 	vdso_addr = data_addr + VVAR_SIZE;
 	vma = _install_special_mapping(mm, vdso_addr, info->size,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC,
 				       &info->code_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..4213de6afb9a 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -140,7 +140,7 @@ static int __setup_additional_pages(struct mm_struct *mm,
 
 	ret =
 	   _install_special_mapping(mm, vdso_base, vdso_text_len,
-		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC | VM_SEALED_SYSMAP),
+		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC),
 		vdso_info->cm);
 
 	if (IS_ERR(ret))
diff --git a/arch/s390/kernel/vdso.c b/arch/s390/kernel/vdso.c
index a905f989f910..a9dd3876e7fd 100644
--- a/arch/s390/kernel/vdso.c
+++ b/arch/s390/kernel/vdso.c
@@ -65,7 +65,7 @@ static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
 	vdso_text_start = vvar_start + VDSO_NR_PAGES * PAGE_SIZE;
 	/* VM_MAYWRITE for COW so gdb can set breakpoints */
 	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
-				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
+				       VM_READ|VM_EXEC|
 				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 	if (IS_ERR(vma)) {
diff --git a/arch/x86/entry/vdso/vma.c b/arch/x86/entry/vdso/vma.c
index 4bd3b22beea9..e49d4e4d7b67 100644
--- a/arch/x86/entry/vdso/vma.c
+++ b/arch/x86/entry/vdso/vma.c
@@ -178,8 +178,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       text_start,
 				       image->size,
 				       VM_READ|VM_EXEC|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 
 	if (IS_ERR(vma)) {
@@ -198,7 +197,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       VDSO_VCLOCK_PAGES_START(addr),
 				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
 				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
-				       VM_PFNMAP|VM_SEALED_SYSMAP,
+				       VM_PFNMAP,
 				       &vvar_vclock_mapping);
 
 	if (IS_ERR(vma)) {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..f55316b14974 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -569,12 +569,6 @@ enum {
 /* Temporary until VMA flags conversion complete. */
 #define VM_STACK_FLAGS vma_flags_to_legacy(VMA_STACK_FLAGS)
 
-#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
-#define VM_SEALED_SYSMAP	VM_SEALED
-#else
-#define VM_SEALED_SYSMAP	VM_NONE
-#endif
-
 /* VMA basic access permission flags */
 #define VM_ACCESS_FLAGS (VM_READ | VM_WRITE | VM_EXEC)
 #define VMA_ACCESS_FLAGS mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT, VMA_EXEC_BIT)
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c..e1d08f68f646 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1729,7 +1729,7 @@ static int xol_add_vma(struct mm_struct *mm, struct xol_area *area)
 
 	vma = _install_special_mapping(mm, area->vaddr, PAGE_SIZE,
 				VM_EXEC|VM_MAYEXEC|VM_DONTCOPY|
-				VM_MIXEDMAP|VM_SEALED_SYSMAP,
+				VM_MIXEDMAP,
 				&xol_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..e8933ff44aa4 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -124,6 +124,6 @@ struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned
 {
 	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
-					VM_MIXEDMAP | VM_SEALED_SYSMAP,
+					VM_MIXEDMAP,
 					&vdso_vvar_mapping);
 }
-- 
2.56.1

