Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182417;
	b=bJrhxtYyiIniZ5oeHNen3CscRiQASohaYE6OEMSH0BzHQVEFL6BVIf032A2yicJE5n+a
	 VkLwcPRLfUpU+LFy7RbnW36R9m6V/R91gLes188lY9RpCf/NdxstmDi/ofszch9w87RlH
	 qij1M09xbgZP0GkhSkZTBrOaAXSkiQfC3rOH2HoMfpVN2qrHD2R8hl6IPZqHUWTe3H6ix
	 k55RwflWF/M5CIO/jNnkAEdj8yvtaUKnEHauvDQ56DsG74oJxcakB1rkLpk7KRs30maEt
	 93QTdkVbGIfpnf/56h6vWKsz7kRbSXhE1hYdgjHiMPrY8JxDMoUHy55epmGdNOokbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
	b=V8N466+ppLhj8XePe6zxDizkMspSIN4kbd4UNIGxPEGtzFBpCyAUucHr6QYIjaOX378l
	 0WzrIzYRc5YTDTmoBrd1CHDc9GE+BObLErq6xxFZPSrA8gcamL0oRyXpp3eQAiYRy0jrB
	 gCXKYs30RaI2kb3nJuCCnHCtZJkfD/VdkeE/CAaL4SJLiJE8/Iad+9zekjxSueZJmRExN
	 txosCdUolv30ebyRB6SNw+qD/OSqcptgmE8uJLLEWZBUPH8RogKwc+RQKnhnl98Ncj8tM
	 Gz1eiUzKLexmIdZkJ0JobmsfUjcOYbY91tepZ/+jZhRI33cbBI+su87M69NwUWqOzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F841606A321
	for <linux-s390@vger.kernel.org>; Fri, 25 Dec 2026 07:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F841606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7709305eec.0
        for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 23:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182416; x=1798787216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=wwp+8bZsDH8fGTzpHVelhYjRyMJoVFjoha9JHJdStOyZDyTG9BpMvspmlPcJKEDv4M
         CYHl20UrB2PyKygdxQf5tjN5GRCT6f+w14CEcams2FJsg8av8YcYrq0zUbEqxN9R82pr
         Hx9SznjOnBTKVVlRQkEuaZ4DMERoyffvhVSAWD7i407N4429pZNGw4j2xeKwkOMvfLAF
         CcGSsQ9k4I8LPd8oggNnfe5//O9UcPg5tP44zOld5ZrHoqeTLgoN38fH8L6nZrrdEgiP
         TxlJKURV6MrsVMqM3pWVEXV41I4hsvMbWIjslTsjnTmPI/MGuUXkPape7v/kEkcBUMms
         VIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182416; x=1798787216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=jzDpwBpemExEC1PfgabFzu50ZjPb/cbI9CdtaqIBlJxX2kpsPUYYpdWWC7kip4xo7k
         cxV968t12zNdpQ/SxFb/dbL7+7aM9+BvIHseBzsQe+zKgklbQBYiUCHUmX/rJWAha3E0
         wtc0tvSjByXc9DlBfQMGucXnmbkOIvxOIRi9mRxssrudZ2J9hPV5obwC04iSV8D+COck
         ESUoska1/mPhSkSi4bw1LlecLrKpNa2fgwn6ONelcU4AthGEqlYaMRxRls14bzkcSseN
         vBX6BjXbptUVXPnP70zzDgQlN4n8rR91beNkaQTliMSyd0JxgthcGkseKBtN9raYTImB
         8zOg==
X-Forwarded-Encrypted: i=1; AL+hErGGBymB9204Dn6guQuvY6vvi0S/g0m3lmIyTE1zz2AEMst/ADKnlMwbm9gAQsJOkLK+FT3NeZPM/6SL@vger.kernel.org
X-Gm-Message-State: AB4q+uE0RFw5zxSNqqD2MYw53nWOLhSYis10NPbxsVbJwGohu+3Y0KUP
	bqvt8RkqCocxv3tb+KPjMumLk2Bo2JX4PiODS6z1iN80pXew5jYlGK0a
X-Gm-Gg: AZFdTZfebAIoIF+sQsvQMTK1qfY3h078bpllzE1fqkAu/I9sNTLCXeDUIOPXyLFA8JA
	QNGwp2Y4DH+dh22k+VSTEqKz13qpK6WCYnbrcToVWfooJ6LM9kwZeHhQMa56KfABfsAhyIcjspR
	O41HOzPOEG00TYVHnPp3AdYyYAt3xTdy3yTrrO62T8M2yMg0zNDsRHtlJxb0fVMWle9CD1B+SlX
	KPN/LbmSQL0ngQgLDDHHgggc63IhKN/X/Z4hXqeXi90QZJSmQTTWHJvDxSv6HB4UN/4Jx0Y2cc9
	sk3RVrgddun+MZ8PEb+80IkC6ilv3mRUnawJR9UdwW8K6MSYygKIxmwYPmjVZL9j5eT7wDhwbTs
	duBMssTTyIz347aFeZngxfB1fEiL0JCc1sRbKOYTYkYvd9dOn7J+clitOSmb/8itDX8WekoGNr7
	kwYXMQOzTeg4C0rvVTA9Gs02Pdh1BW8NYUmJucgRablAZ7PjfXlRBKhy/JGKa6RBRCsk0+NjQmR
	42f3/NgtvMk7jIsVkALnJOdzapKMg+RdqmPcxZjEJADnSfKh81VzLCy3u0UAQZskKC1P5E1LZ//
	HkYyHA57g+yoiiZRrm4eeNaZDhUPAHvKmvnSz4Cz8B469n7ICQEsif/O69GH8WXOsQ==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15312264eec.29.1798182415695;
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71369026eec.24.2026.12.24.23.06.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com,
	zyr_ms@outlook.com
Subject: Re: [PATCH 1/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Fri, 25 Dec 2026 15:06:42 +0800
Message-ID: <20261225070642.94687-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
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

Hi Daejun,

Tested this patch (with patch 3) on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with patch 3's test (kvm_intel.ept=1):
  x86/async_pf_access_test fails as expected ("Guest read was a write
  fault in the host").

- With the series applied:
  * kvm_intel.ept=1: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  * kvm_intel.ept=0: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  No warnings or errors observed in L1 dmesg.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
