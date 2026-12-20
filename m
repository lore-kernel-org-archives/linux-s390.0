Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=y8UY/0q68ZnPbzCL7MJ5HWixN1yEJOVAWCQNfU4feDsc911H/mhshgKM4iJGVdnEsQ8k
	 HykM07O+Q/X+CWxQa9rwL5U1VRF2pMeJlRgLKQLPgCFBEKsgIuV3l3xChdqm0843GEUrI
	 x0j8I1VIRVOYa4nJEBUh5oaGCrZxh5Ocm3H4cLfxQTPnBGV0ikiEhAvn45NDjjwWWDIGm
	 SQ0N57Y3f0VL46aSgvuKWMJsNLf6PJqlzfQxvPgla26YZWNunSmVNMS7CdDCNpaYmizt3
	 e+3ebLE3FpNCVsFxk9f0FDZ2bxTiapQGX+K1Nl5+SBLWbp74Do7V7sHosEmaDZWjmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=WxVU709Fw5t2FW9NV/rfmQD7P/m4/0QexaN8ER01JE/An/BaZZ4WIihcUMlYsWNn9R+B
	 ZxwKMI5KCUcsz9Vqd97umudhq4AeEH9s80xZnKWXH5SESDV3G1Y98QjXswW/TcvvYrdno
	 IIaiheUNPtNW/W3kyZSXgfCfZ1O3FxlIQVSjrpVWb5pOKFDtcb5wrHKQruO5m1g5yCJo7
	 bgkreO/bbRozwY0ww3xxJLSII8FSQNcr8uznP5S7lM3qKoidAAf2Qalue7U9wPCiCaR8b
	 rzQoppcbJLc3IjicXDm8+J/g+cKn+pvICmKK/BvE14GspNoP52rr8Ly8ESX3zR2WVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92773606A337
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92773606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso30030885e9.0
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=b6Bg3zWr13BNjViWPC67OvGZBhitwyqanYcC8ARA4QBb2iFIfmzpd9fu8rtVAoGajr
         kbnDz8Tvos+q9yaG5MSaBONLNX/IXSyyf7DN+2hoxoeXDnNeL0UqYJaktpY4PxjkYtPS
         rRKHNZiQRj3lVfUGCHw6kQEcgwmOW0sgOzG8ZLttLM48Xka7fLki7VPwvnQbaEYuGFig
         p5Ay30eT0SotGfePNN7QEVn0/GT4XGxJScb9/9YlNWCwhYOm+75Ag4873G2f4y5HMWhB
         3BpjfUNmVc52wjRT1+FVwKiaT6snTAKlSjrZ/+vy6TiUlvEU2Au2ujI5Rt37DaJzC53x
         kMLw==
X-Forwarded-Encrypted: i=1; AL+hErFNcpWxjR9a7Ly1mCyOTsU0U4LTaorQpDWjw1GmRIgaBgr3LR//MpitUoYkN2BIRVIktBBq9Uewzzi/@vger.kernel.org
X-Gm-Message-State: AB4q+uHez3rtgBnJbxfN0QL77Or4V8J662Tb9girJpea+t3kL6GZxlvs
	yfS4K6uBSDBLZD25MKLn5Y8Ihff6RbSG8aom+1n6eyIUljgnmW6ywKI9y0SkFM4ukDc=
X-Gm-Gg: AZFdTZcTxaoZ803e1mbkGV9B5UNgIPZyrUpDSpwy8HuY2/odOC4rCDikGnyUXxtbiAs
	/qqjIxmA0tTC3KVPYBW5jfjCzNrlAODWoClM8pyXibN8+kfXkk8JLHy/yAPj62FE9YyMGIUx+Vc
	4Qg0ZtALw2IhNHiFEINMQUvo1LrT1yfvzckv3UfOVZMI8h7Wcm34uGRGEqywGazCYhPod3v0K+8
	E6IRYC6GI9LwPFOmObU+j/UeAjqAGL+Qb7IeqXjomjC7ZoGoqgeODXx8e6gnAMp7ma4wLAlGlwi
	a5hLQKMqGtl5DMoo9vKqveeoKt1Oz9E4p2etxfFX4ChDWJNEbGsE6dPd1IdAIRxf72zM9IdnV9J
	x5Qt53MaM7eCXph3KAtwXFjFi7Wfwq3rvMaQdDXsyg/w8r7ARVallLOqFkxoP9c2WK8IclsEyAM
	Wf5NwlBZ9XcmMiZUF0HNGZGaVSWdk39nvKl6oaaS0gjxuiBimA4xS6dn4ZAFOSGQROgqOS2DV2j
	Ith6rX71vG3HKhZb2M4lcNnQStBS5ab3LygpyHSHsp63iDOrDgxxfPvRiPq8lFkhkAKHiBb/KcT
	Zs1HdB+rFQWZoZpVBUksqICTZ+R5mg0bxgW/4/PUSbOhTS9+xGsNOPDU83BlKBrRpX7bCTCMQGq
	01Zh9GYpbe9Blp8AXIycmU8v1nABHG5JgygTRYPXRB+VYGKGt7M7j1U5a/503GhCTrrXoxILJCw
	MIOkMj+b51YNewXJ/kqXMIKKTLd+Nz2F89Z5EkjGj7hXhnLJRrpwY9lno9VisQzis4eoFbXkBTo
	EVXV+H/S7bsQOEQA4AUQPHMHX6C7/CysZS1fCIcGc8=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
