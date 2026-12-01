Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105863;
	b=jar9MtSzv3uhxSxC5f8r+Iz74IrXxhgCwITfZQ45YisEACqzkXjRclMi9wsm+7/mSLRh
	 l4OO7wwJUyOWAfw0JbRjOP0/Q4xQTGIsKlwlm+hzLv29lwruG92dB5N7b7VzzKVJ2yVuF
	 QZupUeT0g8cqALsxMFUlDrmzPDJKmj9WQoLmfQzfBgeVANN3KS3kU84JWA/lWqf0yn5Ee
	 VwLjhM6QerihjQec8fvbVbS+NTPgDumMTnrJFPhUG6vQFbn0Y6yPixSU79BykGIlKxCfI
	 Z6ZkcmNNkaPbjl+HMYm79soqnSvxW2ZhIU0U3y2HeuGX9nQYj6iDMDLH0mBPTPcmE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
	b=WHOv6VaZT3NBuaC18ahV/0BO01BJb+Q143UrvCaFHF8PIJErxXJBUewBfmTCJoysNYYj
	 HQHQ22z8zZMy8Cj8Qk8bQDdKRE3JSNdNUJnClnYAMksRwHQcCXrzacOtMeHcdcVuQTJSq
	 zs9PtxigrGBMkcCYWyaOa1+PoaPq9wNVyjvfyw6K78PytESSz2VYMGhsk8RMLnoaj+i04
	 lYi+8wRgxlxYqm6dZSsMUYZ7+FEGlY/pdlhhG3zjPue4QMmeGPXbo3GtT1xJbvsF4N2P+
	 NS88PeqUkZvNsifS2mC8YnTSkHJZMn+8yiWC1DUA7TYhFO5O5ozs/vhZcKJNTKtyaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE54606A31A
	for <linux-s390@vger.kernel.org>; Tue,  1 Dec 2026 06:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1934130b3a.1
        for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 22:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105862; x=1796710662; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=BtswiIf77swyVcYbh0zPO+tJbH5CuYTH3eGXjw0hSw5/OcnndcmqaK751OiHe/oRpf
         F+U8TwXqQHSxuKIEc7nXpWtTjZh+Y3rRCTUic0hdk2oBxDcQwt1ocQMX8C+i1vRZ4Kev
         bzBIbZHx17IT9xrPc0mgMW8mfftzkZ19Zye3sCh8somAt/0/THweynZMY+TXmPiV0NnW
         NeYB2PY/qpSBc+Mi30Yr2+mDuKGmX9juievApMzUB6vWRYGVzK9NuZVi0bu90oxcgcvC
         ckrG+ubvjJV85EvjPtmNWE9PkZE1995J2smUWwYr4AN4jGYvhkhLU5ZcxEyOyjVk3NCe
         m/KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105862; x=1796710662;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=XRnJ0lMnFZDr3Wk1fnVVRlDkYm5klxCEwnL+P4g4EAbbQvLM+PV5Dwnpaxpw9DhsaY
         zxIsync1GBPJe7IPRB/9SN37EaxhrDtQfnAO5XwbGtbU4FbeXNByuZuSam4H+4nFitqT
         poWE/O+PGxyD4fhTCNNhaz0bozVa/OrmHmgQifxda3oOzw+p7n+TtiMBAWDjfuNRzRCt
         vbkNBwp0PmofDxSNegMAtVKOxWfgrKPStQKF+JhRztOHWLXQf1AGBFgWMHqkhQXRDDFI
         8NV8VYt0UpiaAlk5pM5tBY53AqZ8u1f3X+R9JW6MWqm7u31w5UClnU/qrt1PQfzBmneH
         rDCg==
X-Forwarded-Encrypted: i=1; AL+hErH69TrbOQ0kjNG1N4F+GZmpm5HWoFx+LDJ85b7ho0XkO4y2MzX3CAo/4Pn4NYbhiLERxt90KncOXthr@vger.kernel.org
X-Gm-Message-State: APuU4Z92FdZN8ABqQD6YtVtSBRCd1+J8VjCWy0rQme7mUCIRV6wW4aOP
	Lg1SDguOek3KZw/EDKM2KNkXT+3EjykKVsQzqOl7o9aAmm+0fSX8dSlh
X-Gm-Gg: AZFdTZdt+5JF/ZtT3USfEmt1NKXPLEig0BS+AFJ8rS6MKg6TVLPpFu9XIXrLqYGc9OY
	WYyfG1hN1VA0vgH0qKQIV0Vvwkk64mSkYHrBLQhxCBfRlBFbA+wzvCCTH/hirJYzx0UAAy3eOjI
	jPIJujZUVZgkxI8IE875rLonzKghiNW7uxJR6OzFU+etuG11RfQZD8J7nbIkWq+ziVyBKDx+qiV
	NaqrB4H3/HvAE+xFJleGNawY8KhytRXfVgHVvDQi2lcnHj9hx0m20oZfECzYcp3ih4U43H3u9g0
	XfLCRM8+/GNzmtKy8OBphQxIvNe2/mk07Xo7o3ZUlILSe/x1a3qICDDr+NfdOxY5Y2xc3aT+uxX
	jJljklODjnlM7hCnZ+fBNKSMWW4NuM4ataPMGnWg/nPxSrEwrd3lU/X1pfo8xjt01rbbKi2aYNT
	7GIAEvhgm7kV0vO8MRUg9wbOLHpcFsyPC3ISAyMv7t9SKjBeFcOGxfme6HcUjE8Q/3fjgVAhh13
	lT4BuSJ4SJp47WdZJdY3eHzVpo2xGRjB3r7Xh5fLabTk2tnRDy68DCLWwIamG5gBxjSc/hOtPXf
	94sK0LGjQQoRkAIpPwYkhteVZ51ikOTW70++csR2IjW9lMURvvmiZOGU7mqe/tpbF59LVR3tx7R
	gnXU00vOR3mA8ig==
X-Received: by 2002:a05:6a20:c6c8:b0:3f9:9114:8030 with SMTP id adf61e73a8af0-4014ee51501mr38629130637.72.1796105862110;
        Mon, 30 Nov 2026 22:17:42 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f83dsm19214714b3a.39.2026.11.30.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:17:41 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: willemb@google.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 01 Dec 2026 14:17:30 +0800
Message-ID: <179610585056.84615.2078192857285494033@gmail.com>
In-Reply-To: <willemb.db8d33da2b70@google.com>
References: <179550535135.21127.16258389542236461283@gmail.com>
 <willemb.db8d33da2b70@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Willem,

Thanks for the careful review - you are right, the conn->freed write in
smc_conn_free() (under lock_sock) and the new read in smc_cdc_msg_recv()
(under bh_lock_sock) are not mutually excluded and would trigger a KCSAN
data race.

I have sent v3 with WRITE_ONCE(conn->freed, ...) in smc_conn_free() and
smc_conn_create() paired with READ_ONCE(smc->conn.freed) on the CDC side.

Thanks,
Qican Ma
