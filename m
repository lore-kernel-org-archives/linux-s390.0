Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207226;
	b=oyMWB8wrKZaZNIKTeT0Ei5qJ/Yz/kqujUU9KvmFfxGHWOniBFen92ZqoZ62wb32MoFi3
	 Z5RV5+Mngo3K9DRHfyBpwYNX9sRXnNtubI/j1EigpqzI1ycowKLL++HfsceHX0BKkFDdq
	 aQAkvh6Jr/ygEYw9FbgjfUhtBY7D1byJPxJXzKwzAHibrPzkvFLfkNyOTiO8YF7JM3PCb
	 y5b6g/PwPdhJums4hnyH35kIx1x0nHfcdfU/HzRw1gOhR+ItY4VI15TY9kwocOwtNqo+w
	 mKE5Q+XqCFIS+qIfyuhN4W0wbXXth8M+CZUNhGXJYPwun576PKvjz7rsyXkj912c6zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207226;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=ipv5os/CuYdDYS1F0BqcZkqYXNfmLoGyHfbYtDovNwnkCabmma7SIzvv+KTrFcGQg0B8
	 +/BA6sqvgRR83RqkD5o5EEkjW8Bf5iUloAV3ZUJU4NH8U6749tai7EEZmE2KNXZaXHU44
	 b5YvzaJXeWfxKYgHy3Vn3l4Je1Le2Ab8icPKOtOwflHrc/jt7JdtAts2mzsTn/2Hwl4zn
	 Z9wRjOhQrVDApD3dq1ueDtI57nVqXfp5L+ystlo7mmCYtw3b6Tq3yjn00L6KF1RPkVJCD
	 VEyz5Xx0bNfOZXXDEDV5EZF3aIVcMyxF6344qnE0QhC4kxx2m2yizJeVV/8163rRAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC20606A31A;
	Wed,  2 Dec 2026 10:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E26AF221D7;
	Wed,  2 Dec 2026 10:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC64F13505;
	Wed,  2 Dec 2026 10:27:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hsX1HXbyD2vjZwAAD6G6ig
	(envelope-from <clopez@suse.de>); Wed, 02 Dec 2026 10:27:02 +0000
Message-ID: <43d74d02-3363-4c50-b567-6cdbaef15314@suse.de>
Date: Wed, 2 Dec 2026 11:26:54 +0100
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
Subject: Re: [PATCH v3 5/9] mm/mprotect: add MM_CP_PERM_UPGRADE
To: "David Hildenbrand (Arm)" <david@kernel.org>, kvm@vger.kernel.org,
 linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-riscv@lists.infradead.org, seanjc@google.com, pbonzini@redhat.com,
 akpm@linux-foundation.org, peterx@redhat.com, ljs@kernel.org,
 imbrenda@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>
References: <20261112142039.907090-2-clopez@suse.de>
 <20261112142039.907090-7-clopez@suse.de>
 <3314e44d-dbfe-45da-a1b0-8337784a5e86@kernel.org>
 <5412ba3a-ff32-48e8-b5a1-d46b97cf5f8f@suse.de>
 <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
From: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>
Content-Language: en-US
In-Reply-To: <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[21];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Level: 
X-Spam-Flag: NO

On 11/26/26 3:12 PM, David Hildenbrand (Arm) wrote:
> On 11/15/26 23:03, Carlos López wrote:
>> On 11/13/26 7:51 PM, David Hildenbrand (Arm) wrote:
>>>> diff --git a/mm/mprotect.c b/mm/mprotect.c
>>>> index 84bcfe0281d3..8c0fcd10f5a3 100644
>>>> --- a/mm/mprotect.c
>>>> +++ b/mm/mprotect.c
>>>> @@ -767,6 +767,17 @@ static const struct mm_walk_ops prot_none_walk_ops = {
>>>>  	.walk_lock		= PGWALK_WRLOCK,
>>>>  };
>>>>  
>>>> +static bool vma_flags_is_perm_upgrade(vma_flags_t old_vma_flags,
>>>> +				      vma_flags_t new_vma_flags)
>>>
>>> Two tab indent.
>>
>> Will fix
>>
>>>> +{
>>>> +	vm_flags_t old = vma_flags_to_legacy(old_vma_flags);
>>>> +	vm_flags_t new = vma_flags_to_legacy(new_vma_flags);
>>>> +	/* VM_ACCOUNT does not affect page tables */
>>>> +	vm_flags_t mask = VM_READ | VM_WRITE | VM_EXEC | VM_ACCOUNT;
>>>
>>> Why is VM_ACCOUNT a permission upgrade? At best it's "no change".
>>>
>>> What am I missing?
>>
>> It isn't, this just means to cover the case where mprotect(PROT_READ |
>> PROT_WRITE) on a private read-only VMA sets VM_ACCOUNT as well. Without
>> this, the change is not detected as an upgrade.
> 
> Why is setting VM_ACCOUNT and upgrade for permissions?!

The mask contains the bits that may be added on a protection change that
is an upgrade. PROT_READ -> PROT_READ | PROT_WRITE | VM_ACCOUNT is an
upgrade, so VM_ACCOUNT needs to be in the mask to be detected as such.

> I'm sorry but this is all way to shaky and confusing.
> 
> Take a step back and think how to do all of this cleanly without making this
> code here unmaintainable :)
> 

