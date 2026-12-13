Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132857;
	b=UMi9+w9PwRJjDNj9EQ7G5pzWj9E5Iz8TvFMVeNhpO/odG14/mQyWUq2RV/X0AokBnKS9
	 BWkVgb6PkMizq53H2xT2P2pz/teTE7/1vtcVdhLJE61H49P6GMbg/P+a1TRgmRYsfy3V6
	 Gbsen4zS/YC+40qDKcENK8diGu3QNRzvGDgq1yTjTtaLaaxAcdweXji5ivKyU4HVUtXwj
	 hqYBN40KQtCyaynGNGwxEwwmhvlDhi90J9VaJEQ3/dKPB7eoT5Y8no4bmPazNxzrwLBJ2
	 xcohDFdKI7XCLuEzj+NyuKeVu0K++fUvE7yY5SqSw88MPtDWWfv1inWq48HYtOP5Ytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
	b=ewg5DWvoayY19pkTlWQPCa2HGx+SyIoj3QA3q2SB+8Vwprt62q2enJceI6mkhjiijyM5
	 6P4J7QWC2JcRX9AR7dKk0uzUKYuvp7PVoaetP9MAtT181z9deZg+VyYLsCchUtykFsA8k
	 xJadWwdH8O7PhKPH7pv1Uwa0SNFjnuynIttPnCdTgtPRpuZ0x4s8WCKO6N5d8EamGoYEI
	 gjaLw9lCceGxf11f6MBEW5NtNzzDgPwzPK673etmsukuXptTYo6X/xxAMJkPIlnZy10Cn
	 KRYVSO1RdjV0SX201oPue1QSHh9XnOYVbZKZDZQoVE7nNcbK4g0iJnRlg8TCucmGJEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E1B606A329
	for <linux-s390@vger.kernel.org>; Sun, 13 Dec 2026 03:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E1B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1464137a12.0
        for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 19:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797132855; x=1797737655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=HdJb0+qiCtDC2A6bfQ8kXijopVfrneYoz0a3ouq5ZYDy7+itrNYrBSgGlziuQcPzNO
         5jQovqfrli6BMSZSqJvK3FCmWtrF9a3UnfZ6qu54sUd4Noc9Gk3LbZtpRerriDf1qiz7
         heUg0R0jOKS5cy2/oO3zohXNBUm5io1zWvuEmfo9LMhnqg1VzH6Tz4kW8fvA8z4F+WWG
         7WvZMouNwWmAsEGIr9bkfliKxyYcXQCzCDZfZeh5q8YyRzE381wmA+7zE1dIDPYFMFbc
         nZ5OBb7nYy72NTeYvjfz3fNNxXes4rWKy5QUYaYhLvo7/CgNgGdBD+drTCPJjpdjezTX
         UOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132855; x=1797737655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=057W8HmM0ouoQxV/Fxk7nLYtUlDDgJy0X5NqjmGwxQ5lx3fRZRUK6DbykUQdSHiHWl
         kaYQZK1pHa92T86As4obbuV8yCosEOjD1psgnSfQ8N9rfjhyMbO/MI32dWXu5TkOsiCX
         GABr/R0M9g5xydzzfJcdRxo28uZHgXUxj4IDvFTgJtvK2OTF2ba7KLz7jjoedFA81zlQ
         xLWAlIQ0psNvgi9dDsR6WRlVD7VCsMjKLXWbqSB7EPZb/gcN2Y6upAfYDrqxye2TsyZz
         lGt1CwPc/nd1fxXUdXzbwWJBStP451UfsFuQhpAHJKrQlxyKoydiVHT0VSjLr1ax0NR0
         nONQ==
X-Gm-Message-State: APuU4Z+wO4fIqNa+6vnSMdiCZkyansG1SFIMXXiwFC1lcgGAJfuHGd42
	qbfe7rplh1m6BAi7W8/UIczOz54m9FxUs6wJYGNtiQc3wFFX3oM3EX4eAkk7HbjZfxM=
X-Gm-Gg: AZFdTZea3+iwv8sC+p4G/02lUSf2Ugnte0JPXQsvtWCMSqmt8G2QBXiaYPWPIineS2V
	2cSZv1YK+9D61ajsLKy0SBF22vCwkMmGiF/0ZGyrBX+mN+ubrFX9ukl4KpzUkYEjB/gsHIgvsFJ
	olVQJ86s5Tar2HHvlM1PCpEtpIgwRi7fQtLDfxfmrbaQ6INSfM/xDl5oZh0/SbU9652XruQeIFQ
	d7l6yY30ZVyOHKztD92wjRR88ZWkqEADlvxVrQ68S2bA/kUpFCHtWqxgjQ3p8BPatlRLipXrtDL
	UPf5oWX78jQuQA0x+JjQKseTDrRSLfbfbDeWCC2XKCv9ndVxYluz/8osNhpVpkUuMrKrW1j/lhp
	WwjFbjlWh7DB1KGcBzfeUhhusvK0g9SFfMfU2sAhJFha51kJ2lxoonLpSsNxKVcS4U2P/5eWvsN
	iJpjFf0MEIyQaBL69Pr2PxGck8B4qGh8J1bbiuwy+m98bX0/YqGTihWCq7xySXgyL4vl88VWYOx
	rOxLwyh104uEqsEwWv1yZSobZ22oAkh50pohX0pXhO7uGuwBpdwyRSRFsPqvkTK+hV2H4iq4XB+
	i4pvssNl6IQGC+DcXrXLDePIkkh/JqUp+C7M4Zai5T4DwuKrtA==
X-Received: by 2002:a05:6300:218f:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-4234131c020mr2286578637.32.1797132855327;
        Sat, 12 Dec 2026 19:34:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd9dasm311370a12.5.2026.12.12.19.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:34:14 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Luiz Capitulino <luiz.capitulino@linux.dev>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	stable@vger.kernel.org,
	muchun.song@linux.dev
Subject: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Date: Sun, 13 Dec 2026 11:34:05 +0800
Message-ID: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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

The identity mapping and the vmemmap only cover ident_map_size.  Since
s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
(1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
ident_map_size, so mhp_range_allowed() may accept and
request_free_mem_region() may allocate physical ranges above it.
vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
outside the vmemmap area.

Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
physical address for which the kernel can create struct pages, so that
the pluggable range stays within the area covered by the vmemmap.

Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/s390/include/asm/page.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..32a13d6d4358 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size		vm_layout.identity_size
 
+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  This is
+ * the maximum physical address for which the kernel can create struct pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
 	return __kaslr_offset;
-- 
2.54.0

