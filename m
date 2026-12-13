Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139033;
	b=0HzqmHKyUZKeQNMq04tlL7yKANOwowje3GFNdtfBFONgZnLYoiOsPou/AkOV/c+2445m
	 LoDnQbTfuH9gDXbKiQ4BVMaIE4HPYM/k/26/xEvuY38gAgiutVdFTNf8wZc8CwjQlAvwz
	 +hH6+esQ6ZlwnSK1DqIiL9MiuHQuJeIgQqGl6T9WOoWcL5+9towapWPXGRVtxO/kLJeVP
	 ZcQUb5QcYVhyIIySRE2XGYwtbVzn9hd3U2aKEj2bz4ohEVvZpTmaIq+JR8vwyYY5XpIvl
	 uaYGIxasQbMTXqxGWT1YEPTLIlZOR0rt29+K7n73HIgb2AGzpAQNVBtWdGHvT+hk2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
	b=vEet0U+9GY491l5bP9MjEW9Zy6IO70gLq9HWKG5ANCtZUNDaMDkeOlW2kRXKS3uHrgS8
	 xZ+m7knfwMDE36QQ5gxYDX/FEn6Vin4koIyheXbpA2+Ohbpf+RuuLf0fWPsM2sAY/OD+j
	 VOdzHBpQ0NCkzN7X1Bp4CI/k6539LlE8BIzQMc1JKLirlQ8uws1d9VwrcKPXBCQvdo1UQ
	 qYRSjjWmuxwU+fudQS7okQ8ctlG1zj4FefjNvIRfQqpQAaeY5BFQw6TKXQ4ewYP1CSnwd
	 y9Gz9IPkcWe7/H5HGDl40wwnEGs/q7K7gonppraU+loTlcbzH9vx001pePxZEgBbuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VJ6Q/XJl";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D39606A32E
	for <linux-s390@vger.kernel.org>; Sun, 13 Dec 2026 05:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D39606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJ6Q/XJl
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso10258595ad.0
        for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 21:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139033; x=1797743833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=VJ6Q/XJlMg2ecZXCA6ldto+xe3K66ufKUu/Xvn+e3B/ajH+BHLR3SFbQIPoX7k4QfJ
         yDpS9QKRTeWntSGD3mg1+5vqqA8L9GVehTXRyUaIHIK5nBR6Hv0pemx0ZzX8HSFz9sKD
         BHvY4XLE/COOM8mktSbyflzKb1mCXVoOEXXYiF4f5u/xJB3ebyL9Kyre7AbRE3tHMubA
         KHKUhjZUYndsQxB7Mz0noJHjaxHQyxA1QBe+n+hVsmi8p84IX4BF3V4WaSPGsF72v0Ry
         Jo8IE6iDThk32EKfmoQhgczlUPW/6t+6DNqFSmiEKtRoI810igs/ahaoLPSrq/vyi+d7
         aQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139033; x=1797743833;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
        b=cJZ1vjwq2h9AEHbHWksvE2pc3NnfHNHhHGlJU/4rw6+g5mp4cZGCK1OG9nfZqys66X
         lMWYxXc8xW+AVAJiHmS+x5bj3y32cYUeMDbfAqg/rNRPQVOMOAco0jauBYcV7KP3G+Mm
         fwmOMUsqTJinzgv9mBgLoso652XJt3DPhOeb1RJJbMmamQs9Hk89WADN1+C6MM2K1fjb
         Gv8hN3fyfDtS7GePM8CddaIA7a6uJ62/JQc4lbAHjh58YEsCLByCW8fWTbgTm6F+JKet
         689us86fp9RBCQ9XyBPWgL2Uo4Fz8dZScUy4mgq/feLcmiIcrot/WC5SGryEW4rpElxz
         Pxsg==
X-Forwarded-Encrypted: i=1; AL+hErHeLCh2ABzgtsa0+L0SgT3w6okScZ/SNAiJaNaLyCkQgRJlEIbCVjPePoaU6z4Yc/un2lRZ8P+7OhNC@vger.kernel.org
X-Gm-Message-State: AB4q+uE6f0dv1hNmPTh512m+4v38dtQsCr9oWp7dvq9pzkyK9mJrWNEe
	7CQ+QN61rsF/ZmvRCOideVGr2ATveX50I6ovDCmyg5YxB1e9QwbhYkCs
X-Gm-Gg: AZFdTZdOeHgSHlkz1YcdsGSFAQ2QZ0TEgLoaPxd7Dd6xiXSca5BeIRf++bfsVTC0Xek
	gnqWHI62vej8YFdEa9gQinTdOt0kmqWGk+0POwqdsUMqgxzcXBNkgspTOeFikBi2cbPFc2sK1dZ
	iIfRcd5NOVFy3c7F663Jvyb2flodRGwZLvyQ6iAzbxIyiZh2XlOd+IeOGTrrPaK1M+52VI05jgb
	3CZfsBGT4pxdz8WTCfdimAiSLWES4490DyzcXei5oz0axZOpkMwGffwb9MV9nWUkS+VQP5Tb2Q6
	rvxSJPSvq5ohiosFl6g8hgUYJvxllOjZ9jjmWy+Knt4SfskKlftRbCBB6ncZCUtOrDvVSWDOjBB
	z680PSdPeVb1yYAnMw5qtwP2NKdgn5D3SrmgSRgvmNt0UIHAJQE1jFh5Y9/uiV0H6VJi6CCpVHL
	l468zJX8k2MDBhVTAwWyaTY7FbOO0Jmze0NO4KB4eZMvkS8uc6RNxDk+/j59IAA8k1NUOfbcjLD
	H2aeZ3fu4ZY3cCISSPernZ0vqgbrXWST59G78qrF7vBwWHqpPfPkiFsl5zRU1C++jQMBVxgf72z
	QkYKcXYN36es1rS9Vn1bh2N5WBE3NBzZ736A9WwjmlE3m8AvQA==
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr2662108a91.63.1797139032827;
        Sat, 12 Dec 2026 21:17:12 -0800 (PST)
Received: from [10.5.66.199] ([139.177.225.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm5759737a91.0.2026.12.12.21.17.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 21:17:11 -0800 (PST)
From: Qi Zheng <arch0.zheng@gmail.com>
X-Google-Original-From: Qi Zheng <qi.zheng@linux.dev>
Message-ID: <10f4fc7f-4a04-4ade-ad9d-d1d73fc2af48@linux.dev>
Date: Sun, 13 Dec 2026 13:17:02 +0800
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID: <20261213051702.V7-J9MAcLYkjjKw5svO-tmY7Bt6ITlomjv1w9vlg-b0@z>



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 

LGTM, and there is no functional change at this point, so:

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

