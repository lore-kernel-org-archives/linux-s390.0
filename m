Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882057;
	b=Vnip3+cNrCXU5GMq4nZDlA/Wxyr+97fSwmh+2+sYKUzmka9/9CjmENDOMqdJ4A2EakaG
	 wJfFmVuwcCU4A+Q3njCTAA+SWiLKNe6AaeuwEIxQ5ZdVSCENgg2o+GaflJ6IqHnQ8wXtQ
	 FM8T/lcupAQx5nignjXln3PYBO8VgRrwBksjaMzCJov+29zi415/j2yda7v3fZXd3Wzm+
	 D8ZTEFCjXLrGEQ6hfk59iw2vqz4sbNgKYQBbvgtntYRF9z5RPv7GFZzxivkp0QfskBGVZ
	 0jUZXG0E1eo9FPOsGwjLpdXp6PDwBUXMvgyWw+3hARpDXQ39zo0V+wZPKMJzkvoK4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
	b=If0SfDzoe6rzRwZFTpSs/l1o8QpiEbtbWNPOojSt3xYSc2gvV+fi9ZzuJs3E4j1nVegu
	 eJJCONwL4NmtFOo/K0a8TOWP/qUqtQKH6/Wtoqa68Ck5Q5m2f1P9gVZRC4Es+PGhkL8zJ
	 h2x1EYapp6c5EXGuwUQTQFR2yibhGgerrKmipcfJbwFmQfsGfEWcV6nWX+JM/12VexVAn
	 jJ9GETyxhhX8zPkFEmmyeaR3yQjq42+LyW1r+aZ5JSgiXImYB/xXP763fx80ymAQw58mi
	 06yVcMTc3L8k/jKTj19MnWFhxY34dYrcls5OlwZMq9siSPrxAk3jm+wyHWbFvM6AtQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kweYnCMH;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAD5606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kweYnCMH
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso3463078eec.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 21:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882057; x=1797486857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=kweYnCMH8M7jMAUYdeDMzsVK33Rx9LEV2/SmbVahk8DVW79AP7qGhrN6RMbhiBpZIc
         3+eFrTzJzWR+k/qhucduj+Fq3Ar4iwF1JxK924lFvSwqw/LTjqzosYnnLcUHC0FuW+YR
         gOYbNjX96BqP2GnmiezCvptAwUXvOW421yvHKD3CfdlN0zTalCncaMZbEwxB9PgWL4LP
         LkFWFOl+tDpbhvjj1BQx4jeVRhbXAVIFGOsUIn6Q7bzyB+/9xLN3FL129oFTB1YlnPW7
         gM1uP+bj22vnLzo9s4yZ0caEEiiKUAAcWU97+9MhIkF6P4k7FeGIlcr7KqCpOEjkUGWp
         90VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882057; x=1797486857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=PSvLQM7okJ5p+7DpNvOWVvL68MEYVsKwJWALonO5ZbTUVvBwn/wUkN5GBCHz7GF10S
         BbSYtBN7wCvv5Vm0fscX6/YPKVj60HOghWNN5AcECNmJaL8i59CO4HwJe8fBZD9nibjW
         2MxezsVvyJ3SgPmlvIrZ1S90xro+nhUYPfBhv0piGiQgANjoFd7Tk3p9+uVujjKWbtt+
         3Xk9nIfejMjMM5UawgLmsoPSnvG68eHl1JYz2ZoCfhfsu55OAPAD9aqsnJBkt/s3AW49
         QBwODnEaqeaqkYvF/KQIsbvv9X5Rt0YzFA1FSf4XSacnjbHZizyP5wJ7Cp4kL6ccuHa/
         SpYA==
X-Forwarded-Encrypted: i=1; AL+hErGE2xJFZwO3DhP38+S2kNXoVPkkmR9pKc9h9fj0O/FOvcgu70rnmvQDOk28fbv1O0TjRq/LmhE7b693@vger.kernel.org
X-Gm-Message-State: AB4q+uGRAebJbCxrlMzomDabLVQ1lHb6aTclWCAVt+o7+A1hDLmLEDXN
	PS305z6eM3PehR3IUbcOPA3BUhHQbIM4c6Y5Lj6y5RSoKgKfF+nm2eGB2l2N8voB9Q4=
X-Gm-Gg: AZFdTZf75kjf0f8rgRzYmUsNy+XqlSWBHWl7ZiQsf+Ki0Nycw26g4QnVKZi04o6MfBd
	6seutMMRwRGKkiBiDrE0C9wG8EHwBuBYuq4RmLLDwHm6WDsQryqqc/knwZzSbMm8h1uyOjCxkSo
	uboJKFCbRFXerQfdYJBTVJjNpxsjWbpWr8qAQVKrphG0CJcdr/aomZZ+n0sPLZLiwJ66xm0mxWf
	cqYhGLG7b1bC3vLfJkVdN7z3szhTAHsiF3ULXTjFhdlCwI+mz/Ohe4ky4rIG/RoQjlYClHOLA8D
	mUNVgFXgn8r2Vq9BYlKUlRihth8U/T4Qt3QVdQv2b5GGNJBj2+Kzl3KwbSFXIdq7mgaFeDK5hFX
	5NyfvwYGVL7EdGsOY5iEljWhyWI2q9U1RcwSlhrtVYgLZSVwdU3RIY0xodJ9KXnrWSFIq8vb8ti
	bEdytXutQXJCmj85o8NWRdSVlzYuliiHiBzX8vlo92WKu+wN/ESz5YiWu7sk7eqtcL+kQx8VnUy
	CjOqp/XMeOOhde39Lye4hIpqATy209Jm6nlbus1OsXBr/+u9iNUiiI7UdkKHWgNt/LgVL5oCusI
	j8Q04HJcYFGFfGGOeaSP7tVb0nrg7Y8qbxvxI2WC+JRZmvJaUGGVfSdeqTYEXaj+zGQ=
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr5074255eec.31.1796882056448;
        Wed, 09 Dec 2026 21:54:16 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:15 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Date: Thu, 10 Dec 2026 13:54:05 +0800
Message-ID: <20261210055409.21985-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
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

Hi,

Patches 1-3 make the generic early page-table paths honor
architecture-specific allocation orders and initialization. Patch 4
then converts s390 to the generic vmemmap population path.

This series is based on mm/mm-new at 74c1390e0574, which includes its
prerequisite, "mm: Generalize HVO vmemmap population" [1].

Heiko's HVO series needs to be rebased onto this series before testing.
Luiz, could you then retest the boot-time case with:

	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1

[1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

Thanks,
Muchun

Muchun Song (4):
  mm: make page-table allocation orders generally available
  mm/sparse-vmemmap: honor page-table allocation orders
  mm/kasan: honor page-table allocation orders
  s390/vmemmap: use the generic vmemmap population

 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 include/asm-generic/pgalloc.h   |  11 +---
 include/linux/pgtable.h         |  24 +++++++
 mm/kasan/init.c                 |  13 ++--
 mm/sparse-vmemmap.c             |  18 ++---
 7 files changed, 134 insertions(+), 92 deletions(-)


base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
-- 
2.54.0

