Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350158;
	b=KSI4P8dAKoY7VJFHoOkyVvMPP67WPPB+VikesGvL2+U3zJXpQqmZzwe1rHUnScQRC5gp
	 yoQ71sET8QzmoIp7ihqM2XWgmOj/v3YdJe56Bwo8BnBB2q7+5dFQIXtrmYXXkG6MtTnVm
	 OiozIPiOa2x3FJwIk/tQT3f9Q7vbXfAsFDIKbwDn7vLYyU0BZazWxn33NNAuQPABwpblQ
	 d06ANpvy/B1l+2MBTxOWZN5VEq6iAH9z24P+AQDg8AerLjimbfP2IrPZVK2kDHkt4KEUD
	 WtQXt6D8Ht9NlXt8QU+G44W91O3HRvJ69uwvdCDon2LI8chWQvei4Hzv9linxMk3fSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350158;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=1m0tmaE5w9mUeNAGLePu6E2ABoGoqK9QaDk71mRGVBE=;
	b=sm0+rbmkKBSLO2FO/AoQALGfXp/PSnfP/XH36m+8t+9vocRe2xqoBM39H9yKLth20v4t
	 scezpGbeW2Wsax3CJVelGjm9Mj0dlgh8/0t1DWDIMVleZxdLbDBV6TepFvAiFgfOZ/Wed
	 PghiMel28tPsBJeW2su0DhjRt1qF+Kbqrqd6v5b2YOIjFW7/m4T0Ban5jQqYkapunoH73
	 q4pRG8LLDY0J5+dpbLk7t9oxE3oJvgs9dDdToYm+g27i9qhnOyWyKwQ96XiTqflAoicG3
	 7Ymhlu+jBhsHvMaEqqSUe0F0yO9RGo9u9RV95NQBXL8vA1SiTpaCgWyDXgMF/dx/pUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DIzPmz5Q;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89E5606A322;
	Fri,  4 Dec 2026 02:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DIzPmz5Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=1m0tmaE5w9mUeNAGLePu6E2ABoGoqK9QaDk71mRGVBE=; b=D
	IzPmz5QzVGBDPmaVRA4ZwP4B/RmcHYLzXu0Qd9SunvCDicjfT/qkPA0wnE2uWMS5
	Akfu1tNKtAp+88ik2yKLJQvtKdaZ29ztl/ClyTbu5E6Z/p4Yrdn1O5t3qQDy0+e2
	d6sk1PHzIMNtEwHnQ/U3zHq9hkyeg3lSv4TYTr1kYk=
Date: Fri, 4 Dec 2026 10:09:07 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Anthony Krowiak" <akrowiak@linux.ibm.com>
Cc: pasic@linux.ibm.com, jjherne@linux.ibm.com, freude@linux.ibm.com,
	dengler@linux.ibm.com, hca@linux.ibm.com, gor@linux.ibm.com,
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com,
	svens@linux.ibm.com, mjrosato@linux.ibm.com,
	linux-s390@vger.kernel.org, kvm@vger.kernel.org
Subject: Re: [PATCH] s390/vfio-ap: Unregister the debug area on init failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <6fcbafbb-995e-4623-9cdd-c6378039101a@linux.ibm.com>
References: <20261203161237.1025099-1-haoxiang_li2024@163.com>
 <6fcbafbb-995e-4623-9cdd-c6378039101a@linux.ibm.com>
X-NTES-SC: AL_Qu2SBP+ev0kv4SKbbOkfmUwSj+s8WsO0vf4i245fO5B+jCfp8zsiV2NFGEr73dqwESSpojG4dChuzMtLTYJlcJI06yuClbcf2hXjB5ao6LP0ag==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <7fac4b90.1b9b.1a23ecffab0.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bigvCgD3_17DIBJriax7AA--.5326W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gOXBmsSIMNsMQAA37
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLApBdCAyMDI2LTEyLTA0IDAxOjA2OjIxLCAiQW50aG9ueSBLcm93aWFrIiA8YWtyb3dpYWtA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4KPldoeSBub3QganVzdCBtb3ZlIHRoZSB2ZmlvX2FwX2Ri
Zl9pbmZvX2luaXQoKSBjYWxsIHRvIHRoZSBlbmQgb2YgdGhlCj5mdW5jdGlvbj8gVGhhdCB3b3Vs
ZCBlbGltaW5hdGUgdGhlIG5lZWQgZm9yIHRoZSBnb3RvJ3MKPgoKVGhhbmtzIGZvciB0aGUgc3Vn
Z2VzdGlvbiEKCk1vdmluZyB2ZmlvX2FwX2RiZl9pbmZvX2luaXQoKSB0byB0aGUgZW5kIHdvdWxk
IHdvcmsuIEJ1dCBzaW5jZQp2ZmlvX2FwX2RiZl9pbmZvX2luaXQoKSBjYW4gaXRzZWxmIGZhaWws
IHdlIHdvdWxkIHN0aWxsIG5lZWQgdG8gdW53aW5kCnRoZSBwcmV2aW91c2x5IGFjcXVpcmVkIHJl
c291cmNlcy4gSSBkb24ndCB0aGluayB0aGlzIHdvdWxkCnNpbXBsaWZ5IHRoZSBlcnJvciBoYW5k
bGluZyBtdWNoLgoKQmVzdCBSZWdhcmRzLApIYW94aWFuZyBMaQ==
