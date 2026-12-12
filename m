Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060113;
	b=AlVGMVO2n6ODOoiWXwelOEHPphA2IzpFDLvMkxZEA1DadHV38HdNa+RKUevef3cRG8IA
	 G71c8yr3AMbzAGvjjWMa1XN5iPVaBuZw1yJU5wB7+T5BdGgfXcfob4lqVgIV9tC8//3gL
	 DNWEO+Yj2yXNcyx0wM3E+RETswMyqt/NwKFWay2xbC1aT+bd0mDR8rguzEslDwMvnCwYM
	 fAVGE7QNv3BMvkh5O4oSKrTPoMIe9hVEqiJu82Eur5TEmcVBVioVa8/tOANP2B3bRfMAr
	 iFA7MA0lXzDVfUUzHowV0Es/kWe1k2yBQbStlWxuClcTRUyxz6CmR1dlWiKNsMVcuCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060113;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
	b=l0iqHAtLg2+vkUkTGuf7gn+Mu+vlWeKA7oGdG8cBsNdcfVCmtjVoWsC2ukI36ICmn89M
	 IwFsMzYd4XD9X5apvz/wR0uXvM0CEe0DLHMkcEgEO/j1jGtPZFmAsKj4U0sCSCrzeMJRP
	 Yn6iJaGGumP8EvQ9+Xhi1v9T1ehXlcicRUn0db/6sNHYxS6DmThQZ64B9DyRd9vX8oVkH
	 0/QzyISMXpIHFuzG5yL23irX4zdthW9+clu9n0YMCWgMLkiRymi3QnvsQyL1lkf3drZYk
	 Xbl8Blked9qp/wPAmL0rge74SXP5iQCKJA0pktf0j0Y4DmlzwuwFm0YLHH7ixU6uSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVP3wpD+;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0F0606A329
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 07:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVP3wpD+
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797060110; v=1; x=1797664910;
 b=xVP3wpD+r362ha/ZDaHjmtQWiw48J+/2Ydj0QQk7QZQz+UzHauP8Fz4t7sD3t6LMbae6dGaH
 UM06kkCLIVhHb6Nt5SAawUJUwWsc4px/gB8+c2n2qT72UC9dq1jqw9/MUJaQu/7r/k53Cl4sN2z
 fro/w3w5dStbzMoYm2Qys86A=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id adf6b558e55db7ad;
	Sat, 12 Dec 2026 07:21:49 +0000
X-Mizu-Trace-ID: adf6b558e55db7ad
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: hca@linux.ibm.com
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	luizcap@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	arnd@arndb.de,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] mm/kasan: honor page-table allocation orders
Date: Sat, 12 Dec 2026 15:21:42 +0800
Message-ID: <20261212072142.54579-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210115613.2684136-4-hca@linux.ibm.com>
References: <20261210115613.2684136-4-hca@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, Dec 10, 2026 at 12:56:09PM +0100, Heiko Carstens wrote:
>From: Muchun Song <songmuchun@bytedance.com>
>
>The pre-slab KASAN shadow population path allocates one base page for
>every intermediate page table. This does not follow the generic
>page-table contract for architectures whose tables occupy a
>higher-order allocation.
>
>Allocate PMD, PUD and P4D tables using their respective orders and
>initialize new P4D tables like the lower levels. Architectures with
>order-zero tables retain the existing behavior.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Tested-by: Heiko Carstens <hca@linux.ibm.com>
>Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
>---

Handy that early_alloc() already aligns to size :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>
