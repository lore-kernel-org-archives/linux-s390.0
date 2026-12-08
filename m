Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=ZL2suGBpQhM6kcEwSCZ+oASXzQtticCh8Jk/7kvn8fO1YAbZcLZmyuPBRL+L2ACyaf6U
	 DoSWXEvdytVPniWIOAxxBeqfN9s3fKGGaFrNk3MtW86gv0oGxA3amUu7kA9A736kc/aX3
	 A9L2rhw9t56U8D+C2ZyzhWkrYYrR02dPLOwZ8wN+FJSjNOPu9B1aqouopD0RXjwF+hv20
	 JGaYtbXD68gxbViuDoJWWn4G7D5b19E8k5DcFJNOjKXbBpQdQzLdrTe0bfs5d55WaRYMX
	 8dRECfJpiad749u2C4oxuPRx1TodJVYZpLxQrcloMGJzNU39q/apK+77+lCTY+wQsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=okgXFxT0AhE21+mtA+2KJIgUkaAHZxYIxXJwdZ7RND8AvtEwyGdMqgLq+Hv2hnGw1t9K
	 360nWsxmd2cCU+jPUSnKe4bWYv1MkHBDkR/7SARiMEERtPYYBLkeO9fWe9XdS0Ex4vHZi
	 RVIsZL74QrlI2+bSOs2O5oTVdRGbPtNniCffz0cLtMK0Iyp5IjTQ/tpSPCFVfXIRdBG1e
	 O76SLE+YgTh9o3BYMLUsMkfwTN5nZe0Gz5ps+WXc5xQhLGyU7osR65uIAnCvnFgzDqbuJ
	 1kb+wfbphBbyT5BuxHfFqXROjbp/qVNNTmJ7RiO6CQvfoXGJgI/XKcCQ3Cp4iQ5qA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB260606A33B
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB260606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1726846f8f.2
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=IASa8/Wu1CuKHlXCwy+We5KUmW4ytMKLV+GJmBAAW8yF3Tjp8CzqS5J0cbt6k/+LTD
         DW1n2j61sypcOAOn0lPZRQAJpLXFqk+2jyiMX/KxoktJYmhKhm1knQbK8dAkyVCzDBHe
         w3uaoetOWO1lrmvt+O4xalOTdEFGPSa7rqtt3qNUH/KZlJ8dDcVebXVoCcknl6jMeXzW
         x7yfY/owso03o/O1dmDRsGHfhCbjQrTkHJrarUNmPXavzuxI+3sh/0aWeCuiVMoOumZG
         cCtvHzL2g2svZ7IPRa7Dpfkc7t1aYZz9rXampc/E4TioGIu3hhxl8iIWJeAQvUYDMZps
         LyZg==
X-Forwarded-Encrypted: i=1; AL+hErGN/R4T1JE0zjexevND3mGYREFLMO9CkNFG6ZvaiI/xPy+LJTiCUmTIgjO7ue3nENSRrPchZh6+s1z0@vger.kernel.org
X-Gm-Message-State: APuU4Z8H/HXcIsNE9YMMxv7M7YLbcivLr4e26wa3Zp2LH9lzwbl9atGW
	4piFTRze0n/ffszHIJAavytiGN8wNpIYS0wTx4Jyl5zLM0yf6hJeYKmo2uPG8mZ9MlE=
X-Gm-Gg: AZFdTZfDNYl2pUpjhFvW6jpiFMb2dXeiiQOPTqzez8ndqEphXC8hsHGzq/06nsfLe1l
	qZw+WDReglA31OSGZmeGTKvbDvVc1C7aPqOObcROQXStqPxwHmbZ+SUybDushBjH6EXXLLULWeY
	DCAgrqPnY1hJ6UaEvigaoKxzeJSfgOV9YTwL1z4DVve1d45SeRLypW2fpA+R412xxED8b3RNx8k
	lWp0LqIRBIOHgthYuaCabROPi907rvrS8jUVhh7fcBdkTEke5jNNml5cR5QKff1D8sP4bb/bLkK
	SUrLmcAC4n4m1L0OZdh0XK7xEcHah+ruWxVllHyAEPXoLUJWpNsQohaQbvWk3r7VDcH/S5Uqu7a
	wP7BJFWZsWSDM0BRT3ZvUDJQVuoZIaN8vCKie43q9qmjJ0d/x7zkBI8HD04HhE4IIt0kmy9Zemg
	cQrFNDz2atM74pLLDsgn4BBzfk3gTGZshanRMR3ZwOoii0MiuTIUM4o19MwesNF+UO9IPYixtZW
	8Jegnklirv7Xvwc3vZ5GNpmLCN3cMafQVGgiZrdsuoH60ZyeGdpZzodSc2/qMXZ6/iq9x+f8p3O
	3x4+nYVbnPh+ablgIJ+wkkWLn26aNYyHsea++ib1ID0HjjiTboYqZuUlqUpC56Ydty/lSb2tjFj
	CrFYLdcc+L9+WKT7AYl45IDcrUQa4lKPgIrEinn2YAS6rL2ATHNW/ezMmrAoCorQQxy+IZis7RQ
	24Kw3Y23Ubmz/IU4w+sV3TUxNUf4FfDFsYS2f1Eykv7m76HVhppAeX4WrQEV7kw00t96A/UWy98
	/yt9w0Q4A==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

