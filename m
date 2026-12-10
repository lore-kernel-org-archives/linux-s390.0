Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921457;
	b=ZwIefunZ6o9kgGZL0RFcjF9ZrhpOXdvpsS+OGPnr6E4yqWCzG2HNCowc0u4/FbbsBHn/
	 e31i2VxDqOnJ2BhuKaXFgoYkQ6a9LnHSJwHdnmVpF2V+LYv5KOm5YpZk09rtChVdNzrlP
	 byvryG3zg5QflJ5Nq7x4Kl4hZ6GuC6M3asimPwSXrO2G+4bVT/mGXDmrnPwAgrWzh6JY+
	 hLrFMPWz1diF6GqpJ3hr1NlB5lBgjlfF+wIlq7lhEBTzKZXkOCQrkyyfEDjXr6lu/93SZ
	 mDfxTfU5+5xo057wfeY+YZR8L/ffG4zB4NMmzzAedGToVxFiC42F5U6JhhAqS8q4vng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921457;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=DLd2WOd8h3IOHvmgvygMbIGAXNMBJNRMxKiC2Dl3BOw=;
	b=wY20f83q220p9IEvDcy0ekNFKxiTPCulkTjv1J8Tk2tS4h8vcfhyAlBMcJQbuXRreDER
	 K0cxLl0miTgw5UhcGmQgBpo88usWxFR4QpmfLXu+NF3iLda2RprgzGb4aTQLXmvUixPRI
	 TQintd5fSf1/uKVm4HE8Q3W1EZaE2rsF5ZjOVOBDc3lFXHxwIpNxJw5qw2/YaWXxE24nj
	 T2rSAOEOa/32xUIMqGBfW417yqA8mEGVNg2q/bXQC7F6WkhWdRwACtcYBKW0QJTTNvccT
	 XzZ7YmNE6cbOp5kLgR+M0VX83Ra6e0Yzu271E/1CcolXHMjxhe+eymxYDz8e9inY5tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUu9+VkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6284A606A327;
	Thu, 10 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUu9+VkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCF31F0092B;
	Thu, 10 Dec 2026 16:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921457;
	bh=DLd2WOd8h3IOHvmgvygMbIGAXNMBJNRMxKiC2Dl3BOw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SUu9+VkXzFcXkCyUWnTmrNYnQ1xJvJr2onrsFBhZNSfBbMm+jHxgeIH0MSlyFdsw+
	 J9coKZERhvRfSVAVSB1S0O7MyF2gyGgTlv2wm/t/AL8UDjQvGuFDrkzGK1nw1balPD
	 WTIhaiVxagHwyAuueUnrtJM2uE7pQreI9InJ2ttlAbw98pO8yTwrlcGsGISjiWcyRz
	 6UothYlTugYWB84BhZbAksF3cdQUUfZaCPQnNvqXQyhcK2niYOMYNzWSQrLh0iaEG7
	 U07gpjAU3YwmzadXHWMKc0yBqIymGRmJncoIKdCd55pJzGgtLdpPE3SzEGNn+0UxG2
	 8o/1zFDjskhng==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 17/19] s390/execmem: Add EXECMEM_KPROBES range
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Mike Rapoport <rppt@kernel.org>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
In-Reply-To: <20261207150127.1701117-18-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-18-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 18:50:48 +0200
Message-Id: <179692144863.4191794.1669971877083894381.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Heiko,

> Add an EXECMEM_KPROBES range with PAGE_KERNEL_ROX protection, so that
> execmem_alloc(EXECMEM_KPROBES, ...) returns ROX memory. This makes the
> s390 specific alloc_insn_page(), which calls set_memory_rox(),
> obsolete. Remove it in favor of the generic implementation.
> 
> All supported machines support EDAT1. For hypervisors which do not
> pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
> alias is left writable for the sake of simplicity.
> 
> This needs to be addressed probably in common code execmem.

I'm not sure I follow what exactly needs to be addressed in the common
code.

> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/kernel/kprobes.c | 16 ----------------
>  arch/s390/mm/init.c        |  7 +++++++
>  2 files changed, 7 insertions(+), 16 deletions(-)
>
> diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
> index 9bfff628c9bf1..d97fd3b9e3dbb 100644
> --- a/arch/s390/kernel/kprobes.c
> +++ b/arch/s390/kernel/kprobes.c
> @@ -21,9 +21,7 @@
>  #include <linux/slab.h>
>  #include <linux/hardirq.h>
>  #include <linux/ftrace.h>
> -#include <linux/execmem.h>
>  #include <asm/text-patching.h>
> -#include <asm/set_memory.h>
>  #include <asm/sections.h>
>  #include <asm/dis.h>
>  #include "entry.h"
> @@ -33,20 +31,6 @@ DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
>  
>  struct kretprobe_blackpoint kretprobe_blacklist[] = { };
>  
> -void *alloc_insn_page(void)
> -{
> -	void *page;
> -
> -	page = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
> -	if (!page)
> -		return NULL;
> -	if (set_memory_rox((unsigned long)page, 1)) {
> -		execmem_free(page);
> -		return NULL;
> -	}
> -	return page;
> -}
> -
>  static void copy_instruction(struct kprobe *p)
>  {
>  	kprobe_opcode_t insn[MAX_INSN_SIZE];
> diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
> index 18ce7ea2f6537..e12c69e73cb93 100644
> --- a/arch/s390/mm/init.c
> +++ b/arch/s390/mm/init.c
> @@ -332,6 +332,13 @@ struct execmem_info __init *execmem_arch_setup(void)
>  				.pgprot	= PAGE_KERNEL,
>  				.alignment = MODULE_ALIGN,
>  			},
> +			[EXECMEM_KPROBES] = {
> +				.flags	= EXECMEM_KASAN_SHADOW,
> +				.start	= start,
> +				.end	= MODULES_END,
> +				.pgprot	= PAGE_KERNEL_ROX,
> +				.alignment = MODULE_ALIGN,
> +			},
>  		},
>  	};
>  

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

